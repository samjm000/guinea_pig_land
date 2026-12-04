# Game design: confirmed scope and gaps

## Direction
Cozy GuineaPig Land with richly painted storybook scenery, a Perkin player and realistic painted guinea pigs. The release target is a standalone Godot 4 game for Steam under Stellax Games. Preserve the current art direction and creator designs.

## Perkin creator
Heading: Create your perkin. Tops, Bottoms, Size, Skin, Hair, Eyes. 11 tops and 9 bottoms in current source. Independent height/width; head, hands and feet remain fixed width. Hair style/colour; brown thumbnail heads. Eyes colour/size. Random initial appearance and Randomise changes all nine settings. Long waves keep face clear with natural curls. Hands connect in front of cuffs and neck connects to head. Start Game currently opens a small click/keyboard-movement browser room with a pet interaction, not a complete game.

## Guinea pig creator
Tabs: Fur, Colours, Pattern, Eyes, Size, Name. Live still preview; one to five distinct selected coat colours. Nine fur styles: Smooth, Fluffy, Scruffy, Long-haired, Curly, Rosette (Abyssinian), Crested, Spiky, Wavy. No Rex, Teddy or hairless. All 48 named palette colours are in prototypes/guinea-pig/model.js and the reference colour chart. Retain coat detail, exclude anatomy from recolouring, never add unselected white.

Patterns: Plain (1 colour), Half and Half (2), White Middle / White Face (2–5 including White), Spotted / Patchy / Striped / Saddle / Face Mask / Eye Patch / Speckled / Patch (2–5), Three-Colour (3). Patch uses darkest base. **Snow Tummy is exactly 3 colours, no extra markings**: lightest tummy, middle body, darkest head. This supersedes the original brief's proposed 4–5-colour expansion, which the user rejected. Incompatible patterns are disabled; invalid current patterns get a visible valid fallback. All selected colours must be visible; perceptual lightness ordering uses stable ties.

Eyes colour/size independent; whole-animal size consistent. Current eye palette/ranges are provisional. Nonblank name required. Confirm purchase with a permanence warning for name, fur, colours, pattern, eyes and size. Returning from confirmation costs nothing. Confirmed identity persists locally.

## Economy and care
At the start, the player designs and names their Perkin and names three randomly generated free starter guinea pigs before entering the world. Every guinea pig, including starters, can issue demands. Individual preferences affect how often requests appear. One pig might often ask for carrots while another prefers grass and cushions. Regular feeding and fulfilled demands keep each pig happy, with a visible happiness meter. The player cares for their pets, earns guinea coins and grows the collection to a maximum of 50 pigs, including starters.

Start at zero coins. A completed demand earns 0.5 guinea coin. A new guinea pig costs 10 guinea coins. Store the balance in integer half-coin units (1 unit per completed demand, 20 units per purchase). Block purchases at insufficient funds or at the collection cap. Previewing, cancelling and receiving starters are free. In the pet shop, walk to a wire-mesh cage to open the existing guinea pig creator. A confirmed purchase creates the pig for the player to carry home.

## In-world care

The player physically guides the Perkin to pick up supplies, reach the requesting pig and deliver the requested care, or carry the pig to its destination.

| Demand | How to fulfil it |
|---|---|
| Carrot | Harvest a carrot from the garden vegetable patch and bring it to the pig. |
| Grass | Gather grass in the garden or park and feed it to the pig. Grass is part of regular feeding. |
| Dandelion | Gather a dandelion leaf in the garden or park and feed it to the pig. |
| Brushing | First collect the brush from a table in the guinea pig room. It stays in inventory for later grooming. Brush the requesting pig and show colours appearing around it and floating to the ground. |
| Throne | Pick up the requesting pig and place it on a throne in the throne room. |
| Pillow | Pick up the requesting pig and set it on a cushion in the guinea pig room. |

Guinea pigs move around when taken outside or into other rooms. Loose pigs sometimes pass through doors inside the house, so the player may need to track them down. The Perkin needs a walking animation that works with the player's chosen appearance.

## Animation requirements, NOT supplied
One reusable animation family per fur style: walking, resting, eating without baked-in food, sleeping, popcorning. Separate carrot, grass, dandelion leaf and brush. Player performs grooming; no self-grooming animation. Aligned fur masks with stable marking coordinates, pivots, separate eyes/skin/paws; mirror travel when appropriate. No separate animations per colour combination. These production assets are absent from this handover.

## Locations
Recovered scenery includes the Perkin cottage room and the painted pet shop/conservatory. The browser shop uses a crate control. The standalone world needs the connected house interior with a guinea pig room and throne room, the garden with a vegetable patch, the park and the pet shop. Exact room layouts, routes and links are open production decisions.

## Sources and uncertainty
Sources include the working creators, the original creator brief and four reference images, the recovered handover, and the latest gameplay brief. Older chat file attachments and animations are unavailable in the recovered material. See [PROGRESS.md](PROGRESS.md) for verification results.
