# shellcheck shell=bash
set -euo pipefail

if command -v magick >/dev/null 2>&1; then IM=(magick); else IM=(convert); fi

require_tools() {
  local missing=()
  command -v rsvg-convert >/dev/null 2>&1 || missing+=(rsvg-convert)
  command -v "${IM[0]}" >/dev/null 2>&1 || missing+=(ImageMagick)
  if ((${#missing[@]})); then
    printf 'missing required tool(s): %s\n' "${missing[*]}" >&2
    printf 'install: sudo dnf install -y librsvg2-tools ImageMagick\n' >&2
    exit 1
  fi
  command -v optipng >/dev/null 2>&1 || printf 'note: optipng absent; PNGs unoptimized\n' >&2
}

src_exists() { [[ -f $1 ]] || { printf 'source not found: %s\n' "$1" >&2; exit 1; }; }

svg_h() { src_exists "$1"; local a=(-h "$3" -o "$2"); [[ -n ${4:-} ]] && a+=(-b "$4"); rsvg-convert "${a[@]}" "$1"; }
svg_w() { src_exists "$1"; local a=(-w "$3" -o "$2"); [[ -n ${4:-} ]] && a+=(-b "$4"); rsvg-convert "${a[@]}" "$1"; }
svg_z() { src_exists "$1"; local a=(-z "$3" -o "$2"); [[ -n ${4:-} ]] && a+=(-b "$4"); rsvg-convert "${a[@]}" "$1"; }

fit_square() {
  local base=$1 out=$2 n=$3 bg=${4:-none}
  "${IM[@]}" "$base" -background "$bg" -resize "${n}x${n}" \
    -gravity center -extent "${n}x${n}" "$out"
}

optimize() { command -v optipng >/dev/null 2>&1 && optipng -o7 -quiet "$1" || true; }
