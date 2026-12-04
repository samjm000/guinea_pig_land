# Asset manifest

SHA-256 hashes, byte sizes, provenance and status for every raster file are in ASSET_MANIFEST.json. Repeated asset hashes are intentional prototype-local copies. Current artwork is preserved, not a claim of final production approval.

| Group | Contents |
|---|---|
| assets/characters/perkin | Base parts atlas, two wardrobe atlases, Long waves layer, cottage room |
| assets/guinea_pigs | Current nine-style painted fur atlas |
| assets/backgrounds | Painted pet shop/conservatory |
| references/creator | Style chart, menu mockup, 48-colour chart, mint/turquoise reference |
| archive/superseded | Earlier neutral-grey fur atlas |
| prototypes | Editable source plus exact embedded open-and-play versions |

Original brief is references/original-creator-brief.md. Its Snow Tummy expansion is superseded by the user: exactly three colours, no extra markings. Reference charts contain unapproved names/options; follow GAME_DESIGN.md.

Missing: complete world maps, additional rooms/locations, production animation families and aligned per-frame masks, separate food/brush assets, audio, standalone game UI assets and Steam artwork. None were invented or silently replaced. Fellwell assets explicitly excluded.

## Asset gaps for the standalone game

| Needed for | Missing or requiring production work |
|---|---|
| World navigation | Connected playable house, guinea pig room, throne room, garden, park and pet shop layouts. Painted room and location layers, doors, paths, walkable areas, occluders and collision geometry. The recovered cottage and shop paintings are available as scenery. |
| Care and shop | Vegetable patch and harvest points, separate carrot, grass, dandelion leaf and brush art, brush table, cushions, throne and wire-mesh cages. Inventory icons and grooming colours that drift to the ground. |
| Perkin motion | Layered walk cycle with pivots and any additional limb or directional art needed to animate the existing wardrobe and proportions. Carry and brush poses for care interactions. |
| Guinea pig motion | Five production animation states for each of nine fur styles. Aligned fur masks, stable markings and pivots, separate eyes, skin and paws, and held and placed poses. The painted fur atlas supplies stills. |
| Game and release | Standalone demand prompts, inventory, happiness and collection displays, plus sound, music and Steam artwork. Preserve the existing creator interfaces in the Godot port. |
