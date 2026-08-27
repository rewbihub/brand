#!/usr/bin/env bash
#
#   scripts/icongen.sh [target]
#     target: icons | favicon | logos | media | variants | app-icons | all  (default: all)
#
#   ICON_SVG, LOGO_H_SVG, LOGO_V_SVG  -> src/{icon,logo-horizontal,logo-vertical}.svg
#   app-icons builds per-channel (prod/beta/dev) iOS + Android sets into
#   build_variants/, sourced from src/variants/{on-burgundy,all-white}/icon.svg
set -euo pipefail
here=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)
root=$(cd -- "$here/.." && pwd)
# shellcheck source=lib/render.sh
source "$here/lib/render.sh"
# shellcheck source=lib/appicon.sh
source "$here/lib/appicon.sh"

ICON=${ICON_SVG:-$root/src/icon.svg}
LH=${LOGO_H_SVG:-$root/src/logo-horizontal.svg}
LV=${LOGO_V_SVG:-$root/src/logo-vertical.svg}

ICON_SIZES=(16 32 48 64 128 256 512 1024 2048)
FAVICON_SIZES=(16 24 32 48 64)
VARIANTS=(all-black all-white inverse on-burgundy on-gold)

# app-icon build variants (see lib/appicon.sh)
CHANNELS=(prod beta dev)
ICON_ONDARK=$root/src/variants/on-burgundy/icon.svg
ICON_MONO=$root/src/variants/all-white/icon.svg
BUILD_OUT=$root/build_variants
label_for() { [[ $1 == prod ]] && echo "" || echo "$1"; }

gen_icons() {
  local out=$root/icons base; mkdir -p "$out"
  cp "$ICON" "$out/icon.svg"
  base=$(mktemp --suffix=.png)
  svg_h "$ICON" "$base" 2048
  local n
  for n in "${ICON_SIZES[@]}"; do
    fit_square "$base" "$out/${n}x${n}.png" "$n"
    optimize "$out/${n}x${n}.png"
  done
  rm -f "$base"
  printf 'icons: %d sizes -> %s\n' "${#ICON_SIZES[@]}" "$out"
}

gen_favicon() {
  local out=$root/icons base tmp n files=(); mkdir -p "$out"
  base=$(mktemp --suffix=.png); svg_h "$ICON" "$base" 256
  tmp=$(mktemp -d); trap 'rm -rf "$tmp"' RETURN
  for n in "${FAVICON_SIZES[@]}"; do
    fit_square "$base" "$tmp/f_$n.png" "$n"
    files+=("$tmp/f_$n.png")
  done
  "${IM[@]}" "${files[@]}" "$out/favicon.ico"
  rm -f "$base"
  printf 'favicon.ico (%d frames) -> %s\n' "${#FAVICON_SIZES[@]}" "$out"
}

gen_logos() {
  local out=$root/logos; mkdir -p "$out"
  cp "$LH" "$out/logo-horizontal.svg"
  cp "$LV" "$out/logo-vertical.svg"
  local pair name src
  for pair in "logo-horizontal:$LH" "logo-vertical:$LV"; do
    name=${pair%%:*}; src=${pair#*:}
    svg_z "$src" "$out/$name.png" 1;    optimize "$out/$name.png"
    svg_z "$src" "$out/$name@2x.png" 2; optimize "$out/$name@2x.png"
  done
  printf 'logos: 2 (svg + 1x + 2x) -> %s\n' "$out"
}

gen_media() {
  local out=$root/media-assets; mkdir -p "$out"
  svg_w "$LH" "$out/identity-horizontal.png" 2000; optimize "$out/identity-horizontal.png"
  svg_h "$LV" "$out/identity-vertical.png"   2000; optimize "$out/identity-vertical.png"
  printf 'media-assets: identity-{horizontal,vertical}.png -> %s\n' "$out"
}

gen_variants() {
  local vdir=$root/src/variants v; mkdir -p "$root/icons"
  for v in "${VARIANTS[@]}"; do
    src_exists "$vdir/$v/icon.svg"
    cp "$vdir/$v/icon.svg" "$root/icons/icon-$v.svg"
    mkdir -p "$root/logos/$v"
    cp "$vdir/$v/logo-horizontal.svg" "$root/logos/$v/logo-horizontal-$v.svg"
    cp "$vdir/$v/logo-vertical.svg"   "$root/logos/$v/logo-vertical-$v.svg"
  done
  printf 'variants: %d (icon + horizontal + vertical svg) -> icons/ logos/\n' "${#VARIANTS[@]}"
}

# --- app-icons: per-channel iOS .appiconset + Android adaptive res/ tree ---
gen_app_ios() {
  local ch label dir px tmp
  for ch in "${CHANNELS[@]}"; do
    label=$(label_for "$ch")
    dir=$BUILD_OUT/iOS/AppIcon-$ch.appiconset; mkdir -p "$dir"
    tmp=$(mktemp --suffix=.svg)
    square_icon "$ICON_ONDARK" "$tmp" 1024 0.18 "$BURGUNDY"
    for px in "${IOS_PX[@]}"; do
      render "$tmp" "$dir/Icon-$px.png" "$px"
      [[ -n $label && $px -ge 120 ]] && badge_png "$dir/Icon-$px.png" "$label" "$px"
    done
    rm -f "$tmp"
    ios_contents_json > "$dir/Contents.json"
    printf 'app-icons iOS   %-5s -> %s (%d png + Contents.json)\n' "$ch" "${dir#"$root"/}" "${#IOS_PX[@]}"
  done
}

gen_app_android() {
  local ch label adir res d px fg mono bg_svg
  for ch in "${CHANNELS[@]}"; do
    label=$(label_for "$ch")
    adir=$BUILD_OUT/Android/$ch; res=$adir/res; mkdir -p "$adir"

    adaptive_layer "$ICON_ONDARK" "$adir/foreground.svg" 0.62 none
    adaptive_layer "$ICON_MONO"   "$adir/monochrome.svg" 0.62 none
    printf '<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 108 108" width="108" height="108"><rect width="108" height="108" fill="%s"/></svg>\n' \
      "$BURGUNDY" > "$adir/background.svg"

    mkdir -p "$res/mipmap-anydpi-v26" "$res/values"
    android_adaptive_xml  > "$res/mipmap-anydpi-v26/ic_launcher.xml"
    android_bg_color_xml  > "$res/values/ic_launcher_background.xml"

    for d in "${ANDROID_DENSITIES[@]}"; do
      px=$(android_density_px "$d"); mkdir -p "$res/mipmap-$d"
      fg=$res/mipmap-$d/ic_launcher_foreground.png
      mono=$res/mipmap-$d/ic_launcher_foreground_mono.png
      render "$adir/foreground.svg" "$fg"   "$px"
      render "$adir/monochrome.svg" "$mono" "$px"
      [[ -n $label ]] && badge_png "$fg" "$label" "$px"
      bg_svg=$(mktemp --suffix=.svg)
      square_icon "$ICON_ONDARK" "$bg_svg" 1024 0.18 "$BURGUNDY"
      render "$bg_svg" "$res/mipmap-$d/ic_launcher.png" "$px"
      [[ -n $label ]] && badge_png "$res/mipmap-$d/ic_launcher.png" "$label" "$px"
      rm -f "$bg_svg"
    done
    printf 'app-icons Andr  %-5s -> %s (adaptive + %d densities)\n' "$ch" "${adir#"$root"/}" "${#ANDROID_DENSITIES[@]}"
  done
}

gen_app_icons() {
  require_appicon_tools
  src_exists "$ICON_ONDARK"; src_exists "$ICON_MONO"
  gen_app_ios
  gen_app_android
  printf 'app-icons: %d channels (iOS + Android) -> %s\n' "${#CHANNELS[@]}" "${BUILD_OUT#"$root"/}"
}

usage() { sed -n '2,9p' "$0"; exit "${1:-0}"; }

require_tools
case ${1:-all} in
  icons)     gen_icons ;;
  favicon)   gen_favicon ;;
  logos)     gen_logos ;;
  media)     gen_media ;;
  variants)  gen_variants ;;
  app-icons) gen_app_icons ;;
  all)       gen_icons; gen_favicon; gen_logos; gen_media; gen_variants; gen_app_icons; printf '\ndone\n' ;;
  -h|--help) usage 0 ;;
  *) printf 'unknown target: %s\n\n' "$1" >&2; usage 1 ;;
esac
