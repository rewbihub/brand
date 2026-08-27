# Real Estate & Wealth Building Institute brand assets

Logos, the product mark, color, type, and usage rules for the Real Estate & Wealth Building Institute (REWBI). This is what a partner, designer, or vendor needs to use the brand correctly.

Quick rules: write the name as **Real Estate & Wealth Building Institute** or **REWBI**. Keep clear space around the mark. Never recolor, stretch, or rotate it. The full rules are in [Usage](#usage).

---

## Logo

The primary lockup pairs the skyline mark with the wordmark. Use the horizontal lockup by default. Use the vertical lockup where width is tight, such as avatars, posters, and signage.

| Version | Preview |
|---|---|
| Horizontal (default) | ![Horizontal](logos/logo-horizontal.png) |
| Vertical | ![Vertical](logos/logo-vertical.png) |

The default lockups sit at the root of [`logos/`](logos), as SVG for vector use and PNG for quick placement (an `@2x` PNG is there too). Five recolored treatments live in subfolders:

| Treatment | Path | Use it on |
|---|---|---|
| Default | [`logos/logo-horizontal.svg`](logos/logo-horizontal.svg) | Light and white backgrounds |
| `all-white` | [`logos/all-white/`](logos/all-white) | Dark, burgundy, gold, or photographic backgrounds |
| `all-black` | [`logos/all-black/`](logos/all-black) | Single-color print, engraving, stamping |
| `inverse` | [`logos/inverse/`](logos/inverse) | Busy light backgrounds. Keeps a dark wordmark |
| `on-burgundy` | [`logos/on-burgundy/`](logos/on-burgundy) | Backgrounds at or near `#610D2E` |
| `on-gold` | [`logos/on-gold/`](logos/on-gold) | Backgrounds in the gold range |

[Browse all logo files](logos)

---

## Product mark

The skyline monogram, used on its own where the full name already appears or space is tight: app icons, favicons, social avatars, watermarks.

| Version | Preview |
|---|---|
| 256px | ![256](icons/256x256.png "Product mark 256px") |
| 128px | ![128](icons/128x128.png "Product mark 128px") |
| 64px | ![64](icons/64x64.png "Product mark 64px") |
| 32px | ![32](icons/32x32.png "Product mark 32px") |

The vector master is [`icons/icon.svg`](icons/icon.svg), with one file per treatment: `icon-all-black.svg`, `icon-all-white.svg`, `icon-inverse.svg`, `icon-on-burgundy.svg`, `icon-on-gold.svg`.

PNGs ship at 16, 32, 48, 64, 128, 256, 512, 1024, and 2048px. `favicon.ico` bundles 16, 24, 32, 48, and 64.
[View all sizes](icons)

---

## App icon build variants

App-icon sets for iOS and Android, one per release channel, so testers can tell builds apart on the home screen. The mark sits on burgundy with gold gradient towers and a white skyline.

| Channel | Badge |
|---|---|
| `prod` | none |
| `beta` | gold pill reading BETA, burgundy text |
| `dev` | gold pill reading DEV, burgundy text |

`build_variants/iOS/AppIcon-<channel>.appiconset/` drops straight into Xcode `Assets.xcassets`. `build_variants/Android/<channel>/` holds the adaptive layers (`foreground.svg`, `background.svg`, `monochrome.svg`) plus a `res/` tree from mdpi to xxxhdpi.

The badge is composited when the PNGs are rendered, so the layer SVGs are identical across all three channels. Only the rendered PNGs differ. Everything here is generated from `src/variants/on-burgundy/icon.svg` for the mark and `src/variants/all-white/icon.svg` for the monochrome layer. Rebuild with `./scripts/icongen.sh app-icons`.

[Browse the sets](build_variants)

---

## Print

Press-ready logo files live in [`print/`](print): six process-CMYK vector PDFs, one per treatment. Each holds the horizontal lockup, the vertical lockup, and the mark on separate pages.

| File | Treatment |
|---|---|
| `print/logo.pdf` | Default |
| `print/logo-all-white.pdf` | Knockout |
| `print/logo-all-black.pdf` | Single-ink |
| `print/logo-inverse.pdf` | Inverse |
| `print/logo-on-burgundy.pdf` | On burgundy |
| `print/logo-on-gold.pdf` | On gold |

The artwork is outlined vector with no embedded fonts, no raster, and no metadata. Ink builds, minimum sizes, and press notes are in [`print/README.md`](print/README.md).

---

## Social

Pre-sized profile and share images live in [`social/`](social): Facebook at 720px, Instagram at 320px, LinkedIn, X and TikTok at 400px, YouTube at 800px, and an Open Graph card.

Large identity renders at 2000px are generated into `media-assets/` by `./scripts/icongen.sh media`. They are build output, so they are not committed.

---

## Colors

Two groups. Signature colors carry the brand, supportive colors give it room to breathe.
Full tint ramps and print CMYK builds are in [`brand-colors/README.md`](brand-colors/README.md).
The tones used in code live in [`brand-colors/palette.scss`](brand-colors/palette.scss) with a
swatch PNG for each.

### Signature

| Name | Swatch | HEX | Role |
|---|---|---|---|
| Dark Wine | ![Dark Wine](brand-colors/dark-wine.png) | `#610D2E` | Primary brand |
| Warm Sand | ![Warm Sand](brand-colors/warm-sand.png) | `#F4C688` | Top stop of the logo gradient |
| Antique Bronze | ![Antique Bronze](brand-colors/antique-bronze.png) | `#986822` | Base stop of the logo gradient, accents |
| Black | ![Black](brand-colors/black.png) | `#000000` | Single-ink artwork |

### Supportive

| Name | Swatch | HEX | Role |
|---|---|---|---|
| Deep Espresso | ![Deep Espresso](brand-colors/deep-espresso.png) | `#3A2B2B` | Primary text |
| Muted Sage | ![Muted Sage](brand-colors/muted-sage.png) | `#8A9484` | Soft accent |
| Soft Ivory | ![Soft Ivory](brand-colors/soft-ivory.png) | `#F5F3EF` | Page background |
| Stone Gray | ![Stone Gray](brand-colors/stone-gray.png) | `#D8D1C7` | Borders, dividers |
| Gray | ![Gray](brand-colors/gray.png) | `#666666` | Secondary text |
| Silver | ![Silver](brand-colors/silver.png) | `#999999` | Metadata, disabled |
| White | ![White](brand-colors/white.png) | `#FFFFFF` | Surfaces, knockout |

Tints of the wine and sand families ship as `wine-mid`, `wine-tint`, and `sand-tint`.

### The gold gradient

Gold is a gradient between two signature colors, not a flat tone:

```
Warm Sand       #F4C688   top
Antique Bronze  #986822   base
```

It runs vertically and belongs to the artwork, so hold it wherever the process allows.
Flatten to a single stop only where a gradient cannot render, such as single-color print,
small foil, or embroidery, and never substitute an off-brand gold.

CMYK builds for print are in [`print/README.md`](print/README.md).

---

## Type

Both faces are self-hosted as `woff2` in [`typography/`](typography).

| Use | Typeface | Weights shipped |
|---|---|---|
| Logotype | Engraved Roman serif, Trajan-style caps | Part of the artwork. Do not re-typeset the name |
| Display and headlines | [Cormorant Garamond](https://fonts.google.com/specimen/Cormorant+Garamond) | Medium, Medium Italic, SemiBold, Bold |
| Body and UI | [Inter](https://fonts.google.com/specimen/Inter) | Regular, Italic, Medium, SemiBold, Bold |

Set headlines in Cormorant Garamond to echo the engraved wordmark. Keep running text and interface copy in Inter. Reserve all-caps for short display lines.

---

## Usage

**Do**
- Keep clear space around the logo equal to the height of the mark's shortest tower.
- Give the logo room and contrast. Switch to the matching treatment (`inverse`, `all-white`, `on-burgundy`, `on-gold`) as the background demands.
- Honor the minimum size: about `24px` tall for the mark on screen, about `0.5in` for the horizontal lockup in print.

**Don't**
- Recolor the logo, add effects, or flatten the gold gradient into an off-brand tone.
- Stretch, condense, rotate, or rebuild the lockup, or re-type the name in another font.
- Crowd the logo, place it on low-contrast backgrounds, or box it in.

**Naming**
- Full name: Real Estate & Wealth Building Institute. Short form: REWBI.
- Use the ampersand, not the word "and."

---

## Trademark

"Real Estate & Wealth Building Institute" and the REWBI skyline mark are trademarks of the Real Estate & Wealth Building Institute. Do not use them to imply endorsement or partnership without written permission.

---

## Repository notes for maintainers

The three files in `src/` are the source of truth. They are the only artwork edited by hand.

- [`src/icon.svg`](src/icon.svg) is the skyline mark, non-square and transparent.
- [`src/logo-horizontal.svg`](src/logo-horizontal.svg) is the wide lockup.
- [`src/logo-vertical.svg`](src/logo-vertical.svg) is the tall lockup.

Recolored copies live under `src/variants/<name>/` for `all-black`, `all-white`, `inverse`, `on-burgundy`, and `on-gold`. The `variants` target regenerates them. Everything under `icons/`, `logos/`, `media-assets/`, and `build_variants/` is generated, so don't hand-edit it.

```
src/            source-of-truth SVGs (edit these)
src/variants/   recolored sources per treatment
icons/          favicon + square PNGs (16 to 2048) + svg marks
logos/          horizontal & vertical lockups, all treatments
brand-colors/   palette.scss + one swatch PNG per color
typography/     self-hosted Cormorant Garamond + Inter woff2
print/          press-ready CMYK logo PDFs + spec & proof sheets
social/         pre-sized profile & share images
build_variants/ per-channel (prod/beta/dev) iOS + Android app-icon sets
scripts/        the generator (icongen.sh) + helpers in lib/
media-assets/   large identity renders, generated and not committed
```

To rebuild after editing a source SVG, install `rsvg-convert` and ImageMagick. `optipng` is optional, and `perl` is needed for `app-icons`. Then run `./scripts/icongen.sh`, or a single target: `icons`, `favicon`, `logos`, `media`, `variants`, `app-icons`, or `all`. Run `./scripts/icongen.sh --help` for usage.
