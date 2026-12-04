# GuineaPig Land — Guinea pig creator instructions

## Purpose
Build an interactive creator opened by clicking a guinea pig crate in the pet shop. The supplied pictures are still visual references, not working UI or final layered assets. Keep the realistic painted guinea pig style (not pixel art) and wooden, parchment, floral menu.

## Menu
Separate tabs: Fur, Colours, Pattern, Eyes, Size, Name. Large live preview updates instantly, no build animation. Randomise appearance; allow free changes before purchase. Show Buy — 10 coins, Cancel, and confirmation. The preview must show the actual selected combination, not just a stock picture.

## Nine fur styles
Smooth, Fluffy, Scruffy, Long-haired, Curly, Rosette (Abyssinian), Crested, Spiky, Wavy. No hairless, Rex or Teddy options. Preserve the approved silhouettes and realistic fur texture.

## All 48 colours
White, Ivory, Cream, Beige, Fawn, Honey, Golden, Caramel;
Apricot, Ginger, Orange, Copper, Rust, Chestnut, Light Brown, Brown;
Chocolate, Dark Brown, Black, Slate Grey, Grey, Silver, Blue Grey, Steel;
Pale Tan, Taupe, Mushroom, Sand, Dun, Mocha, Umber, Ebony;
Blush Pink, Rose, Lilac, Purple, Blue, Sky Blue, Teal, Turquoise;
Mint, Lime, Green, Olive, Sage, Yellow, Gold, Red.
Use the supplied colour chart as the visual reference. Select 1–5 distinct colours; remove or replace before purchase. Only chosen colours may appear in fur (natural shading is fine; eyes, nose, ears and feet are separate). Never automatically add white. 

## Pattern rules
Use the following 14-option list from the earlier interactive prototype as the working list. The example charts include extra names that are not automatically approved. Disable incompatible patterns; if a colour change makes the current pattern invalid, choose a valid fallback and show it.
- Plain: exactly 1 colour.
- Half and Half: exactly 2; split front/back.
- White Middle: 2–5, including white; white band in middle.
- White Face: 2–5, including white; white on face.
- Spotted: 2–5; distinct spots.
- Patchy: 2–5; irregular large patches.
- Striped: 2–5; repeated bands.
- Saddle: 2–5; contrasting saddle across back.
- Face Mask: 2–5; contrasting facial region.
- Eye Patch: 2–5; contrasting region around eye.
- Speckled: 2–5; many smaller irregular flecks across coat, including head. With four colours use all four.
- Three-Colour: exactly 3; three distinct coat regions.
- Patch: 2–5; darkest selected colour is base, all other selected colours appear as patches.
- Snow Tummy: at least 3; lightest selected colour on tummy, middle colour over body, darkest on head. For 4–5 colours the placement of extra middle colours needs approval; suggested use is additional body markings.
For other multi-colour patterns use all chosen colours, maintaining defining pattern; precise extra-colour placement is a proposed implementation detail to review. Rank colours by perceptual lightness with stable tie breaking.

## Eyes, size, identity
Eye colour and size are adjustable independently. Size scales the whole guinea pig consistently across animations. Exact eye palette and size ranges are not final; the earlier prototype used brown, black, amber, green, blue, purple, grey, red and sliders. Require a nonblank name before buying. Show a warning that name, fur, colours, pattern, eyes and size cannot change after purchase. Cancel confirmation returns to editing. On success deduct exactly 10 coins and save the new guinea pig; insufficient funds prevents purchase. Never charge for preview or cancel. Starting game: zero coins, three random guinea pigs, player names them; no purchase charge for starters. Completed demand earns 0.5 coin. Store currency in half-coin integer units to avoid rounding issues.

## Animation integration
Reuse one animation family per fur style for every colour/pattern combination: walking, resting, eating (no baked-in food), sleeping and popcorning. Food (carrot, grass, dandelion leaf) and brush are separate assets. Grooming is performed by the player using the brush, not a self-grooming animation. Build aligned per-frame fur masks and stable pattern coordinates so markings move with the animal; retain shading and keep eye/skin/paw layers separate. Mirror right-facing assets for left-facing travel if needed. Use stable pivots and avoid flicker or moving markings. Do not generate separate animations for every colour combination. This ZIP does not include production masks or animation files; those require integration and verification separately.

## Acceptance checks
- All nine fur styles, 48 colours, and the working 14 patterns available subject to compatibility.
- One colour permits Plain; four colours permits Speckled and displays all four; Plain disabled for multiple colours.
- Mint + Turquoise Speckled Abyssinian matches reference, no white fur.
- Patch uses darkest base; Snow Tummy follows light/middle/dark rule.
- Changes appear immediately; name required; insufficient coins handled; cancel costs nothing; confirmed identity is permanent and persists after reload.
- Preview graphics match approved realistic artwork, not simplified SVG or pixel art.

## Reference caveats
Menu mockup has Rex/Teddy, incomplete palette and missing Eyes/Size/Name; follow this document instead. Style guide is illustrative; Snow Tummy example does not clearly distinguish all three regions. Some charts include unapproved pattern names. No executable game code in this ZIP.
