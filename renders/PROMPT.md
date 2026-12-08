# פרומפט למחולל התמונות — סלון ומטבח, דירה 11 בניין 2

## איך עובדים
1. מעלים למחולל **תמונת רפרנס אחת** מהתיקייה הזו (01 / 02 / 03).
2. מדביקים את הפרומפט המתאים.
3. מבקשים **לשמור על הגאומטריה** — זאת הנקודה הקריטית. אם המחולל "משחרר" את הפריסה, מורידים את עוצמת השינוי.

### הגדרות לפי מחולל
| מחולל | מה להגדיר |
|---|---|
| **Gemini / Nano Banana Pro** | מעלים את התמונה ומדביקים את הפרומפט. הכי טוב לשמירת פריסה. |
| **Flux Kontext** | image-to-image, `strength` 0.55–0.65 |
| **Midjourney v7** | התמונה כ-Omni Reference: `--oref <URL> --ow 250 --ar 16:9 --style raw --v 7` |
| **ComfyUI / A1111** | ControlNet **Depth** או **Canny**, weight 0.85, denoise 0.55–0.65 |

---

## פרומפט 1 — 01-salon-dining-kitchen.png (פינת אוכל + מטבח ברקע)

```
Photorealistic interior photograph of a modern apartment living-dining area.
Use the attached 3D render as an EXACT layout reference: keep the identical camera
position, lens angle and perspective, the identical room proportions and ceiling
height, the identical window, door and opening positions, and the identical
position, size and orientation of every piece of furniture. Do not move, add or
remove any furniture, wall or opening. Only replace the flat 3D shading with real
materials, real light and real photographic detail.

Materials:
- Floor: 60x60 cm off-white porcelain tiles, matte, very faint soft grey marble
  veining, thin tight grout lines, subtle realistic reflections.
- Walls and ceiling: warm off-white matte plaster, no mouldings, clean modern finish.
- Dining table: solid light oak top, 4 cm thick, matte oil finish, slim matte black
  steel U-shaped legs.
- Dining chairs: cream boucle upholstered seat and low back, slim light oak legs.
- Pendant: slim matte black linear LED bar above the table, two thin black cables,
  warm 2700K light.
- On the table: two brass Shabbat candlesticks and a bowl of fruit, exactly where
  they are in the reference.
- Kitchen in the background: handleless sage-green matte lacquer slab fronts, thin
  black bar handles, white quartz worktop with matching upstand, matte black
  gooseneck tap, undermount sink, black ceramic hob, stainless telescopic extractor
  hood, cream wooden Venetian blind on the window.
- Balcony door on the left: matte granite-black aluminium sliding frames, clear glass,
  light oak decking visible outside, black external roller shutter box above.

Light: soft warm late-morning daylight entering from the kitchen window and the
balcony door, gentle realistic soft shadows on the floor, slight ambient bounce,
natural white balance.

Style: professional architectural interior photography, 24 mm tilt-shift lens,
perfectly vertical verticals, ISO 100, sharp, high dynamic range but natural, clean
and uncluttered, real estate marketing quality, 16:9.

Negative: no fisheye distortion, no extra furniture, no people, no text, no
watermark, no clutter, no colour cast, no HDR halos, no vintage or Victorian
furniture, no ornate mouldings.
```

---

## פרומפט 2 — 02-salon-seating.png (פינת ישיבה והספרייה)

זהה לפרומפט 1, עם החלפת פסקת ה-Materials ב:

```
Materials:
- Floor: 60x60 cm off-white porcelain tiles, matte, faint grey veining.
- Walls and ceiling: warm off-white matte plaster, clean and flat.
- Sofa: low modern three-seater in cream boucle fabric, straight narrow arms, slim
  matte black metal legs, one greige and one sage-green linen cushion.
- Armchair: matching cream boucle, straight arms, slim black legs.
- Coffee table: round light oak top on a matte black disc base, two art books and a
  pale stone bowl on top.
- Floor lamp: slim matte black stem with a straight cream linen drum shade, warm light.
- Rug: flat low-pile modern rug in sand and dusty blue, no pattern, no medallion.
- Built-in bookcase in the corner: dark walnut carcass, open shelves filled with
  Hebrew religious books (Torah/Talmud sets) in dark navy, burgundy and black leather
  bindings with gold lettering on the spines; one glazed display cabinet with a
  silver chanukiah, kiddush cup, candlesticks and a besamim tower, lit from inside
  with small warm spots.

Light: soft warm daylight from the balcony door behind the camera, gentle shadows,
warm glow inside the display cabinet.
```

---

## פרומפט 3 — 03-kitchen.png (מטבח)

זהה לפרומפט 1, עם:

```
Materials:
- Kitchen: handleless sage-green matte lacquer slab doors and drawers, thin matte
  black bar handles, 2 cm white quartz worktop with a matching 60 cm upstand,
  undermount stainless sinks, matte black gooseneck taps, black ceramic induction
  hob with four zones, stainless steel telescopic extractor hood under the wall unit,
  matte black skirting plinth.
- Window: matte granite-black aluminium frame, cream wooden Venetian blind with the
  slats half open, soft daylight filtering through.
- Floor: 60x60 cm off-white porcelain tiles, matte, faint grey veining.
- Walls: warm off-white matte plaster.

Light: bright soft daylight from the window, warm under-cabinet LED strip glow on the
worktop, clean realistic reflections on the quartz.
```

---

## אחרי שמקבלים את התמונות
שולחים לי אותן. אני משווה למודל ומכוון בחזרה את הצבעים, הגוונים והפרופורציות בתלת-ממד,
כך שהמודל האינטראקטיבי וההדמיות ידברו באותה שפה.
