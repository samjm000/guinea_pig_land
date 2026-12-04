# Game design: confirmed scope and gaps

## Direction
Cozy GuineaPig Land with richly painted storybook scenery, a Perkin player and realistic painted guinea pigs. Future Godot 4 standalone/Steam game. Preserve the current art direction.

## Perkin creator
Heading: Create your perkin. Tops, Bottoms, Size, Skin, Hair, Eyes. 11 tops and 9 bottoms in current source. Independent height/width; head, hands and feet remain fixed width. Hair style/colour; brown thumbnail heads. Eyes colour/size. Random initial appearance and Randomise changes all nine settings. Long waves keep face clear with natural curls. Hands connect in front of cuffs and neck connects to head. Start Game currently opens a small click/keyboard-movement browser room with a pet interaction, not a complete game.

## Guinea pig creator
Tabs: Fur, Colours, Pattern, Eyes, Size, Name. Live still preview; one to five distinct selected coat colours. Nine fur styles: Smooth, Fluffy, Scruffy, Long-haired, Curly, Rosette (Abyssinian), Crested, Spiky, Wavy. No Rex, Teddy or hairless. All 48 named palette colours are in prototypes/guinea-pig/model.js and the reference colour chart. Retain coat detail, exclude anatomy from recolouring, never add unselected white.

Patterns: Plain (1 colour), Half and Half (2), White Middle / White Face (2–5 including White), Spotted / Patchy / Striped / Saddle / Face Mask / Eye Patch / Speckled / Patch (2–5), Three-Colour (3). Patch uses darkest base. **Snow Tummy is exactly 3 colours, no extra markings**: lightest tummy, middle body, darkest head. This supersedes the original brief's proposed 4–5-colour expansion, which the user rejected. Incompatible patterns are disabled; invalid current patterns get a visible valid fallback. All selected colours must be visible; perceptual lightness ordering uses stable ties.

Eyes colour/size independent; whole-animal size consistent. Current eye palette/ranges are provisional. Nonblank name required. Confirm purchase with a permanence warning for name, fur, colours, pattern, eyes and size. Returning from confirmation costs nothing. Confirmed identity persists locally.

## Economy and care
Start at zero coins with three random free guinea pigs for the player to name. New guinea pig costs 10 coins. Completed care demand earns 0.5 coin. Currency uses integer half-coins (20 units per purchase, 1 per care request). Insufficient funds blocks purchase. Current care buttons are simulation placeholders, not implemented feeding/grooming gameplay.

## Animation requirements, NOT supplied
One reusable animation family per fur style: walking, resting, eating without baked-in food, sleeping, popcorning. Separate carrot, grass, dandelion leaf and brush. Player performs grooming; no self-grooming animation. Aligned fur masks with stable marking coordinates, pivots, separate eyes/skin/paws; mirror travel when appropriate. No separate animations per colour combination. These production assets are absent from this handover.

## Locations
Recovered: Perkin cottage room background and guinea pig shop/conservatory background. A pet-shop crate opens the guinea pig creator in the prototype. Additional world maps, named locations, room layouts and progression discussed earlier could not be recovered from the accessible chat excerpts; do not invent them.

## Sources and uncertainty
Current Work creator implementations and user corrections; supplied original creator brief and four images; accessible recent New game idea handover messages. Older chat file attachments/animations are not available as downloadable files through the retrieved history. Visual checking of the latest guinea pig rendering was blocked by the in-app browser; automated tests are not visual approval.
