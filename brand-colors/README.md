# brand-colors

The REWBI color system. Two groups: signature colors carry the brand, supportive
colors give it room to breathe.

Each color below is the primary tone, followed by its four tints from the brand sheets.
CMYK values are the published print builds. Use them rather than converting the hex
yourself.

`palette.scss` holds the fourteen tones used in code, as CSS custom properties and SCSS
variables with HEX, HSL, and RGB. One swatch PNG ships per tone.

---

## Signature colors

### Black

| | HEX | RGB | CMYK |
|---|---|---|---|
| Black | `#000000` | 0, 0, 0 | 75, 68, 67, 90 |
| tint 1 | `#333333` | 51, 51, 51 | 69, 63, 62, 58 |
| tint 2 | `#666666` | 102, 102, 102 | 60, 51, 51, 20 |
| tint 3 | `#999999` | 153, 153, 153 | 43, 35, 35, 1 |
| tint 4 | `#CCCCCC` | 204, 204, 204 | 19, 15, 16, 0 |

### Dark Wine

Primary brand color.

| | HEX | RGB | CMYK |
|---|---|---|---|
| Dark Wine | `#610D2E` | 97, 13, 46 | 40, 98, 60, 50 |
| tint 1 | `#813D58` | 129, 61, 88 | 43, 84, 45, 22 |
| tint 2 | `#A06E82` | 160, 110, 130 | 38, 62, 34, 4 |
| tint 3 | `#C09EAB` | 192, 158, 171 | 25, 39, 22, 0 |
| tint 4 | `#DFCFD5` | 223, 207, 213 | 11, 17, 9, 0 |

### Warm Sand

Top stop of the logo gradient.

| | HEX | RGB | CMYK |
|---|---|---|---|
| Warm Sand | `#F4C688` | 244, 198, 136 | 3, 23, 52, 0 |
| tint 1 | `#F6D1A0` | 246, 209, 160 | 3, 18, 40, 0 |
| tint 2 | `#F8DDB8` | 248, 221, 184 | 2, 13, 29, 0 |
| tint 3 | `#FBE8CF` | 251, 232, 207 | 1, 8, 18, 0 |
| tint 4 | `#FDF4E7` | 253, 244, 231 | 0, 3, 8, 0 |

### Antique Bronze

Base stop of the logo gradient.

| | HEX | RGB | CMYK |
|---|---|---|---|
| Antique Bronze | `#986822` | 152, 104, 34 | 33, 56, 100, 18 |
| tint 1 | `#AD864E` | 173, 134, 78 | 30, 44, 78, 7 |
| tint 2 | `#C1A47A` | 193, 164, 122 | 25, 33, 57, 1 |
| tint 3 | `#D6C3A7` | 214, 195, 167 | 16, 21, 35, 0 |
| tint 4 | `#EAE1D3` | 234, 225, 211 | 7, 9, 16, 0 |

---

## Supportive colors

These complement the signature palette and add flexibility across digital, print, and
branded applications.

### Muted Sage

| | HEX | RGB | CMYK |
|---|---|---|---|
| Muted Sage | `#8A9484` | 138, 148, 132 | 7, 0, 11, 42 |
| tint 1 | `#A1A99D` | 161, 169, 157 | 39, 27, 38, 0 |
| tint 2 | `#B9BFB5` | 185, 191, 181 | 28, 18, 27, 0 |
| tint 3 | `#D0D4CE` | 208, 212, 206 | 18, 11, 16, 0 |
| tint 4 | `#E8EAE6` | 232, 234, 230 | 8, 4, 7, 0 |

### Soft Ivory

Page background.

| | HEX | RGB | CMYK |
|---|---|---|---|
| Soft Ivory | `#F5F3EF` | 245, 243, 239 | 0, 1, 2, 4 |
| tint 1 | `#F7F5F2` | 247, 245, 242 | 2, 2, 3, 0 |
| tint 2 | `#F9F8F5` | 249, 248, 245 | 2, 1, 2, 0 |
| tint 3 | `#FBFAF9` | 251, 250, 249 | 1, 1, 1, 0 |
| tint 4 | `#FDFDFC` | 253, 253, 252 | 0, 0, 0, 0 |

### Deep Espresso

Primary text.

| | HEX | RGB | CMYK |
|---|---|---|---|
| Deep Espresso | `#3A2B2B` | 58, 43, 43 | 0, 26, 26, 77 |
| tint 1 | `#615555` | 97, 85, 85 | 57, 59, 55, 30 |
| tint 2 | `#898080` | 137, 128, 128 | 47, 45, 43, 7 |
| tint 3 | `#B0AAAA` | 176, 170, 170 | 32, 29, 28, 0 |
| tint 4 | `#D8D5D5` | 216, 213, 213 | 14, 12, 12, 0 |

### Stone Gray

Borders and dividers.

| | HEX | RGB | CMYK |
|---|---|---|---|
| Stone Gray | `#D8D1C7` | 216, 209, 199 | 0, 3, 8, 15 |
| tint 1 | `#E0DAD2` | 224, 218, 210 | 11, 11, 15, 0 |
| tint 2 | `#E8E3DD` | 232, 227, 221 | 8, 8, 11, 0 |
| tint 3 | `#EFEDE9` | 239, 237, 233 | 5, 4, 6, 0 |
| tint 4 | `#F7F6F4` | 247, 246, 244 | 2, 2, 2, 0 |

---

## The gold gradient

Gold in the artwork is a vertical gradient between two signature colors, not a flat tone:

```
Warm Sand       #F4C688   top
Antique Bronze  #986822   base
```

Hold the gradient wherever the process allows. Flatten to a single stop only where a
gradient cannot render, such as single-color print, small foil, or embroidery. Never
substitute an off-brand gold. Print builds are in [`print/README.md`](../print/README.md).
