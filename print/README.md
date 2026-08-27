# Print

Process-CMYK vector logo files for press work and graphic-designer handoff.

## Contents

```
print/
├── logo.pdf                 (default treatment)
├── logo-all-white.pdf
├── logo-all-black.pdf
├── logo-inverse.pdf
├── logo-on-burgundy.pdf
├── logo-on-gold.pdf
├── spec-sheet.html          printable spec sheet (open, then Save as PDF)
├── proof-sheet.html         visual proof of all six files
└── README.md
```

Each PDF is 3 pages:

| Page | Artwork | Page size |
|---|---|---|
| 1 | Horizontal lockup | 7.00 × 2.79 in |
| 2 | Vertical lockup | 5.50 × 3.97 in |
| 3 | Mark only | 3.66 × 4.00 in |

Pages are cropped tight to the artwork, with the required clear space built in as padding.

## Which file to use

| File | Use on |
|---|---|
| `logo.pdf` | White and light backgrounds |
| `logo-all-white.pdf` | Dark, burgundy, gold, or photographic backgrounds |
| `logo-all-black.pdf` | Single-color print, engraving, stamping |
| `logo-inverse.pdf` | Busy light backgrounds. Keeps a dark wordmark |
| `logo-on-burgundy.pdf` | Backgrounds at or near Dark Wine `#610D2E` |
| `logo-on-gold.pdf` | Backgrounds in the gold range |

For screen and web work, use the vectors in [`logos/`](../logos) and [`icons/`](../icons) instead.

## Color

These files are process CMYK. Color is written directly as `DeviceCMYK` ink values, no RGB
objects or ICC profiles remain, and the gradients are true CMYK axial shadings.

Black and white are exact. Solid black is 100% K only and white is zero ink, so single-ink
and knockout jobs are already correct.

The ink builds come from the REWBI brand specification rather than a generic conversion. The
files carry no embedded output intent, so they are not PDF/X. Add one at the press if the job
requires it.

| Name | HEX | CMYK in file |
|---|---|---|
| Dark Wine | `#610D2E` | 40 / 98 / 60 / 50 |
| Warm Sand | `#F4C688` | 3 / 23 / 52 / 0 |
| Antique Bronze | `#986822` | 33 / 56 / 100 / 18 |
| Black | `#000000` | 0 / 0 / 0 / 100 |
| White | `#FFFFFF` | 0 / 0 / 0 / 0 |

Gold is a gradient, not a flat tone. It runs vertically from `#F4C688` at the top to
`#986822` at the base, interpolated in CMYK between the two published builds. Hold the
gradient wherever the process allows, and flatten to a single stop only where a gradient
cannot render, such as single-color print, small foil, or embroidery.

The `inverse` treatment uses three colors that sit outside the main palette: `#C69755`
(0 / 24 / 58 / 22), `#9A3454` (0 / 66 / 45 / 40), and an off-white background `#FAF6EF`
(0 / 2 / 4 / 2). These were converted arithmetically, so soft-proof them if you run that
treatment.

On black: the brand specification lists a rich black of 75 / 68 / 67 / 90 for large solid
fields. These files use 100% K only, because the black here is logo linework and fine detail,
where a four-color black invites registration and trapping problems. The all-black treatment
also exists specifically for single-ink jobs. Ask if you need a rich-black version for a large
solid application.

The full palette with tint ramps and CMYK builds is in
[`brand-colors/README.md`](../brand-colors/README.md).

## Technical

- Vector paths only. No embedded fonts, since all type is outlined, and no raster images.
- `DeviceCMYK` throughout, with live CMYK axial gradients.
- No embedded output intent, so these are not PDF/X.
- Metadata stripped. No producer, creator, dates, XMP, or document ID.
- No auto-zoom or forced page layout. They open at natural size.
- No crop marks or bleed, since these are loose logo files rather than trimmed pieces.
- Backgrounds are opaque filled rectangles. No transparency.

## Notes for the press

- Minimum print size is 0.5 in wide for the horizontal lockup. Below that, use the mark alone.
- Clear space on all sides equals the height of the mark's shortest tower.
- For one-ink jobs use `logo-all-black.pdf` at 100% K, or `logo-all-white.pdf` as a knockout.
- For foil, letterpress, deboss, or engraving, start from the all-black or all-white file.
- Do not recolor, stretch, rotate, re-trace, or rebuild the lockup.

## Source

Generated from the outlined master artwork in [`logos/`](../logos) and `src/variants/`.
Pantone spot matches, crop marks and bleed, other scales, or EPS and AI versions can be
produced from the same master paths on request.
