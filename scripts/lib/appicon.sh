# shellcheck shell=bash
#
#   lib/appicon.sh — app-icon build-variant helpers
#   (iOS asset catalog + Android adaptive icon).
#
#   Reuses lib/render.sh for the shared bits — IM, src_exists, require_tools,
#   optimize — so it shares one renderer (rsvg-convert) with icongen.sh.
#   Source render.sh BEFORE this file.
set -euo pipefail

# --- brand ---
BURGUNDY=#610D2E
GOLD=#F4C688
BURGUNDY_TXT=#610D2E

# require_tools (render.sh) + perl, which the SVG surgery below needs.
require_appicon_tools() {
  require_tools
  command -v perl >/dev/null 2>&1 || {
    printf 'missing required tool: perl\n' >&2
    printf 'install: sudo dnf install -y perl\n' >&2
    exit 1
  }
}

# square render at <size>px. rsvg-convert is guaranteed by require_tools.
render() { src_exists "$1"; rsvg-convert -w "$3" -h "$3" -o "$2" "$1"; }

# --- svg composition ---
MARK_VB="249 73 782 878"
MARK_W=782 MARK_H=878

inner_svg() { src_exists "$1"; perl -0pe 's/^.*?<svg[^>]*>//s; s{</svg>\s*$}{}s' "$1"; }

# square_icon <variant.svg> <out.svg> <size> <margin-frac> [bg|none]
square_icon() {
  local v=$1 out=$2 s=$3 m=$4 bg=${5:-none} inner pad fw fh
  inner=$(inner_svg "$v")
  pad=$(awk "BEGIN{printf \"%d\", $s*$m}")
  fw=$(awk "BEGIN{printf \"%d\", $s-2*$pad}")
  fh=$(awk "BEGIN{printf \"%d\", $fw*$MARK_H/$MARK_W}")
  local fy; fy=$(awk "BEGIN{printf \"%d\", ($s-$fh)/2}")
  {
    printf '<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 %s %s" width="%s" height="%s">\n' "$s" "$s" "$s" "$s"
    [[ $bg != none ]] && printf '<rect width="%s" height="%s" fill="%s"/>\n' "$s" "$s" "$bg"
    printf '<svg x="%s" y="%s" width="%s" height="%s" viewBox="%s" preserveAspectRatio="xMidYMid meet">%s</svg>\n' \
      "$pad" "$fy" "$fw" "$fh" "$MARK_VB" "$inner"
    printf '</svg>\n'
  } > "$out"
}

# adaptive_layer <variant.svg> <out.svg> <fill-frac> [bg|none]
adaptive_layer() {
  local v=$1 out=$2 frac=$3 bg=${4:-none} inner fw fh fx fy
  inner=$(inner_svg "$v")
  fw=$(awk "BEGIN{printf \"%.2f\", 108*$frac}")
  fh=$(awk "BEGIN{printf \"%.2f\", $fw*$MARK_H/$MARK_W}")
  fx=$(awk "BEGIN{printf \"%.2f\", (108-$fw)/2}")
  fy=$(awk "BEGIN{printf \"%.2f\", (108-$fh)/2}")
  {
    printf '<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 108 108" width="108" height="108">\n'
    [[ $bg != none ]] && printf '<rect width="108" height="108" fill="%s"/>\n' "$bg"
    printf '<svg x="%s" y="%s" width="%s" height="%s" viewBox="%s" preserveAspectRatio="xMidYMid meet">%s</svg>\n' \
      "$fx" "$fy" "$fw" "$fh" "$MARK_VB" "$inner"
    printf '</svg>\n'
  } > "$out"
}

# --- channel badge ---
badge_png() {
  local png=$1 label=$2 px=$3
  [[ -z $label ]] && return 0
  local pillw pillh y fs
  pillw=$(awk "BEGIN{printf \"%d\", $px*0.62}")
  pillh=$(awk "BEGIN{printf \"%d\", $px*0.20}")
  y=$(awk "BEGIN{printf \"%d\", $px*0.70}")
  fs=$(awk "BEGIN{printf \"%d\", $pillh*0.62}")
  local x; x=$(awk "BEGIN{printf \"%d\", ($px-$pillw)/2}")
  local r; r=$(awk "BEGIN{printf \"%d\", $pillh/2}")
  "${IM[@]}" "$png" \
    \( -size "${pillw}x${pillh}" xc:none \
       -fill "$GOLD" -draw "roundrectangle 0,0 $((pillw-1)),$((pillh-1)) $r,$r" \
       -fill "$BURGUNDY_TXT" -gravity center -pointsize "$fs" \
       -annotate 0 "$(printf '%s' "$label" | tr '[:lower:]' '[:upper:]')" \) \
    -gravity north -geometry "+0+${y}" -composite "$png"
}

# --- ios asset catalog ---
IOS_PX=(20 29 40 58 60 76 80 87 120 152 167 180 1024)

ios_contents_json() {
  cat <<'JSON'
{"images":[
{"size":"20x20","idiom":"iphone","filename":"Icon-40.png","scale":"2x"},
{"size":"20x20","idiom":"iphone","filename":"Icon-60.png","scale":"3x"},
{"size":"29x29","idiom":"iphone","filename":"Icon-58.png","scale":"2x"},
{"size":"29x29","idiom":"iphone","filename":"Icon-87.png","scale":"3x"},
{"size":"40x40","idiom":"iphone","filename":"Icon-80.png","scale":"2x"},
{"size":"40x40","idiom":"iphone","filename":"Icon-120.png","scale":"3x"},
{"size":"60x60","idiom":"iphone","filename":"Icon-120.png","scale":"2x"},
{"size":"60x60","idiom":"iphone","filename":"Icon-180.png","scale":"3x"},
{"size":"20x20","idiom":"ipad","filename":"Icon-20.png","scale":"1x"},
{"size":"20x20","idiom":"ipad","filename":"Icon-40.png","scale":"2x"},
{"size":"29x29","idiom":"ipad","filename":"Icon-29.png","scale":"1x"},
{"size":"29x29","idiom":"ipad","filename":"Icon-58.png","scale":"2x"},
{"size":"40x40","idiom":"ipad","filename":"Icon-40.png","scale":"1x"},
{"size":"40x40","idiom":"ipad","filename":"Icon-80.png","scale":"2x"},
{"size":"76x76","idiom":"ipad","filename":"Icon-76.png","scale":"1x"},
{"size":"76x76","idiom":"ipad","filename":"Icon-152.png","scale":"2x"},
{"size":"83.5x83.5","idiom":"ipad","filename":"Icon-167.png","scale":"2x"},
{"size":"1024x1024","idiom":"ios-marketing","filename":"Icon-1024.png","scale":"1x"}
],"info":{"version":1,"author":"xcode"}}
JSON
}

# --- android descriptors ---
android_adaptive_xml() {
  cat <<'XML'
<?xml version="1.0" encoding="utf-8"?>
<adaptive-icon xmlns:android="http://schemas.android.com/apk/res/android">
    <background android:drawable="@color/ic_launcher_background"/>
    <foreground android:drawable="@mipmap/ic_launcher_foreground"/>
    <monochrome android:drawable="@mipmap/ic_launcher_foreground_mono"/>
</adaptive-icon>
XML
}

android_bg_color_xml() {
  printf '<?xml version="1.0" encoding="utf-8"?>\n<resources>\n    <color name="ic_launcher_background">%s</color>\n</resources>\n' "$BURGUNDY"
}

android_density_px() { case $1 in mdpi) echo 108;; hdpi) echo 162;; xhdpi) echo 216;; xxhdpi) echo 324;; xxxhdpi) echo 432;; esac; }
ANDROID_DENSITIES=(mdpi hdpi xhdpi xxhdpi xxxhdpi)
