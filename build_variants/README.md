# build_variants

REWBI app-icon sets for iOS and Android, one per release channel.

## Channels

| Channel | Badge |
|---|---|
| `prod` | none |
| `beta` | gold pill reading BETA, burgundy text |
| `dev` | gold pill reading DEV, burgundy text |

Badges let testers tell builds apart on the home screen. The artwork is the REWBI mark on
Dark Wine `#610D2E`, with gradient towers running Warm Sand `#F4C688` to Antique Bronze
`#986822` and a white skyline. The pill is drawn in `#F4C688` with `#610D2E` text.

## What's in here

- `iOS/AppIcon-<channel>.appiconset/` drops into Xcode `Assets.xcassets`. It holds 13 PNGs
  plus `Contents.json`.
- `Android/<channel>/` holds the adaptive layers (`foreground.svg`, `background.svg`,
  `monochrome.svg`) and a `res/` tree from mdpi to xxxhdpi.

The badge is composited when the PNGs are rendered, so the layer SVGs are byte-identical
across all three channels. Only the rendered PNGs differ.

To restyle, edit the source mark rather than these generated layers, then regenerate:

    scripts/icongen.sh app-icons        # or a full rebuild: scripts/icongen.sh all

The sources are `src/variants/on-burgundy/icon.svg` for the mark and
`src/variants/all-white/icon.svg` for the monochrome layer. Needs `rsvg-convert`,
ImageMagick, and `perl`.
