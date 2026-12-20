# GuineaPig Land — project transfer and development handover
**20 December 2026 | Stellax Games | Original game design**

## Repository transfer update — 20 December 2026

All 124 recovered asset entries are now available in this repository: 116 new files in `archive/recovered_originals/` and eight identical file entries already present in `references/`. See [the archived originals inventory](archive/recovered_originals/MASTER_ASSET_INVENTORY.csv) for the exact repository path and SHA-256 of each. The existing Godot game and browser creators remain unchanged. The archived files are candidates/reference artwork, not final production sprites; the existing archive is ignored by Godot.

If continuing from GitHub, clone or pull the repository and open this document; **you do not need to transfer the companion ZIPs separately**. The original transfer instructions and ZIP descriptions below are retained for provenance. Private Library identifiers are not included in the repository inventory.

## Start here — new ChatGPT Project
Create a new Project named **GuineaPig Land**. Ask Codex or ChatGPT to open the GitHub repository and read this file along with AGENTS.md. Use the archived original files in this repository. If using the separate historical transfer ZIPs instead, extract all three to the same folder. Keep the originals unchanged.

Use this as the opening message in your new chat:

> This is my original cozy game, GuineaPig Land, which we have been developing across chats. Read HANDOVER.md and the asset inventory in archive/recovered_originals, inspect the artwork and animations, and use https://github.com/samjm000/guinea_pig_land.git (main) as the existing working source. Read the repository's AGENTS.md, GAME_DESIGN.md, ASSET_MANIFEST.md, TASKS.md and PROGRESS.md before making changes. Do not start over, replace my approved art, reuse Fellwell Island assets, or treat an old chart as a current rule. First audit the recovered assets against the repo and report which production gaps remain. Preserve the playable carrot route and browser creators. Work with me step by step to finish a playable Godot game for Steam; show me visual previews as features are implemented and ask me before deciding unresolved creative choices.

## 1. Current codebase — use GitHub as source of truth
Repository: https://github.com/samjm000/guinea_pig_land (public, main; repository and documentation confirmed accessible on 20 December 2026). It is the same repository already used for cross-computer development. The working source is available via the repository. Do not replace the repo with the three asset archives. Clone it on the development computer if not already present:

```sh
git clone https://github.com/samjm000/guinea_pig_land.git
cd guinea_pig_land
code .
```

For an existing clone, check local changes and pull safely; don't overwrite uncommitted work. Open `project.godot` in Godot 4, press F5. New world → name world; Load world restores an independent save. WASD/arrows or click floor to move. E near Garden marker, vegetable patch or pig to interact; clicking named targets walks there and interacts on arrival. Esc/Menu pauses; Save world or Save and return to menu.

The **current README and PROGRESS** report a working Godot carrot route: walk from guinea pig room to a temporary garden, harvest carrot, feed requesting pig, increase happiness, earn half a coin. Named world menu and separate save slots exist, and harvest/delivery auto-save. Fixed Perkin outfit and mostly procedural boots/static pig are placeholders; garden is blockout. The repo reports Godot 4.7.2 script checks for movement, proximity, rewards, save/load, world separation, and a rendered indoor/menu review. These results were reported in repository docs, not rerun during this transfer. Full live playtesting is still open.

### Existing creators — preserve
- Offline: open `prototypes/open-and-play/OPEN-ME.html` in browser; self-contained HTML with embedded artwork and scripts, no server/Node needed.
- Editable Perkin: `prototypes/perkin/`, run `node server.cjs` inside directory, http://localhost:4173.
- Editable guinea pig: `prototypes/guinea-pig/`, `node server.cjs`, http://localhost:4174.
- From repo root: `node scripts/verify.cjs` (Node required, no packages). Use Godot editor/runtime as well; headless tests alone do not establish visual parity.
- Prior creator tests reported 396 outfit/size combinations, 10,000 Perkin randomisations, 1,000 guinea-pig randomisations and 40,800 coat boundaries; visual acceptance not completed.
- The latest working guinea creator is Natural Coats, not the older `GuineaPig_Land_Creator.zip` reference-only archive. It fixes irregular soft-edge spots and speckles rather than square clipping and grey coverage. Both creator interfaces still need porting to Godot. Prior browser collection is local to its browser/file location, not a Godot world save.
- Repo files `assets/`, `references/`, `archive/`, `ASSET_MANIFEST.json` include the existing layered Perkin atlas, wardrobe art, painted nine-style fur atlas and backgrounds. Preserve their exact content and working paths.

## 2. Concept, tone and player
A cozy hand-painted 2D storybook pet-care game with realistic, gently stylised guinea pigs, richly decorated cottage environments and humorous royal demands. The player is a **Perkin** (a person), not a guinea pig. No combat; focus on collecting, naming, caring and exploring. Visual direction: warm painted cottage interiors, vibrant garden/park and deep purple with gold trim for guinea pig furniture. The desired graphics are the original raster references, not simplified SVGs or pixel-art substitutes. Do not confuse this world with other games the user has designed (Fellwell, escape/rabbit game etc.).

### New world/onboarding
1. Players create/customise and name their Perkin; begin with a random already fully assembled person. No slow build/reveal.
2. Start with **three free random guinea pigs**. The player names each; starting appearances are random, not chosen. New purchases let players design colours and the rest of the appearance.
3. Zero guinea coins. No costs for starters, previews, cancellations or randomisation.
4. Enter the home world with all three named pets. Save Perkin, permanent pig identities, locations, requests, happiness, inventory and coin balance per world. Repo currently specifies a 50-pig collection cap (including starters); preserve unless user changes it.

## 3. World and navigation
Map shows only **Home, Park, Pet Shop**. The garden is part of Home; the playpark and attached field are part of Park. All destinations have a way back.

```
World map — Home — Entrance hall
                    ├ Guinea pig room
                    ├ Throne room
                    ├ Bedroom
                    └ fourth separated exit → outside/home garden and map access
          Park — playpark + attached field + pond
          Pet Shop — wire cages, shelves, exit back to map
```

Exact outside door-to-garden/map implementation and collision paths should be confirmed in the first layout playtest. Room access from the hall is fixed: three grouped labelled doors and one separate door, and routes back. No room sign in guinea pig room. Original pictures were designed as the visual basis for these rooms, not ready-to-run Godot scenes.

| Place | Art direction / functional requirements |
|---|---|
| Guinea pig room | Very large, high viewing angle; entire floor carpeted in purple; most dented cushions and play tunnels scattered near edges; clear central walking area. Purple objects gold-lined, not carpet. No pigs baked into scene or label. |
| Throne room | Long, richly decorated corridor with many individual thrones for ridiculous guinea pig demands. |
| Bedroom | Ordinary cozy less-royal room, beige carpet, wardrobe, door, no guinea pig cushion. |
| Entrance hall | Four doors, three together with signs for Guinea Pig Room / Throne Room / Bedroom, fourth separate; exits must function. |
| Home garden | Lawn, plants/vegetable patch and greenhouse; no bird, table, swing or hay wheelbarrow. Source for carrot and gatherable leaves/grass. |
| Park | Playpark + field, pond with waterfall/lilies. Water animation only; avoid moving the scenery/camera, no animals baked in. |
| Pet shop | Wire mesh crates partially covered by towels; shelves containing guinea pig supplies, not hutch; door returns to map, no exit sign on door. Crate opens pig creator. |

## 4. Perkin character creator
- Menu categories Tops, Bottoms, Size, Skin, Hair, Eyes; style/color are sub-options where intended. Current source has 11 tops and 9 bottoms.
- Tops include peach jumper with many small white clouds. Hair includes style and colour; brown mannequin heads beneath hair thumbnails.
- Size independent height and width. Width changes body/limbs, **not head, hands or feet**. Keep wrists and neck joined, no holes; long waves must remain face-clear and naturally curled.
- Eyes colour and size independently adjustable.
- Random initial fully assembled design and Randomise. Every change responds immediately. Preview in same painted style as references.
- Port layers, pivots and masks rather than flattening the design; animate walk for all combinations. Need carry and brush poses. Preserve chosen appearance when entering gameplay.

## 5. Guinea pig creator — definitive current rules
Tabs: **Fur, Colours, Pattern, Eyes, Size, Name**; live still preview must depict actual selections; Randomise, Buy 10 coins, Cancel, confirm permanent identity. Choose 1–5 distinct fur colours. Hair, pattern, eyes and size options only as described in the existing source/confirmed rules, not additional labels from art charts.

Nine fur styles: **Smooth, Fluffy, Scruffy, Long-haired, Curly, Rosette (Abyssinian), Crested, Spiky, Wavy.** No hairless, Rex or Teddy. Rosette should resemble actual Abyssinian whorls, slightly simplified, consistent with painted style. The light-brown style guide is a shape reference. Speckled mint/turquoise Abyssinian is a key acceptance reference: only those two fur colours, clearly speckled.

48 named colours: White, Ivory, Cream, Beige, Fawn, Honey, Golden, Caramel; Apricot, Ginger, Orange, Copper, Rust, Chestnut, Light Brown, Brown; Chocolate, Dark Brown, Black, Slate Grey, Grey, Silver, Blue Grey, Steel; Pale Tan, Taupe, Mushroom, Sand, Dun, Mocha, Umber, Ebony; Blush Pink, Rose, Lilac, Purple, Blue, Sky Blue, Teal, Turquoise; Mint, Lime, Green, Olive, Sage, Yellow, Gold, Red. Use actual palette values from repo model.js. Natural shading allowed but no extra coat colours; eyes/nose/ears/paws are distinct anatomy, not part of coat palette. All selections must show.

| Pattern | Allowed colours and definition |
|---|---|
| Plain | exactly 1 |
| Half and Half | exactly 2, split front/back |
| White Middle | 2–5, requires selected White; white middle band |
| White Face | 2–5, requires selected White; white face |
| Spotted | 2–5, individual spots |
| Patchy | 2–5, irregular large patches |
| Striped | 2–5, repeated bands |
| Saddle | 2–5, contrasting back saddle |
| Face Mask | 2–5, facial region |
| Eye Patch | 2–5, eye region |
| Speckled | 2–5, many small irregular flecks across coat, including head; all selected colours |
| Three-Colour | exactly 3 |
| Patch | 2–5: darkest selected colour is background; all others are patches |
| Snow Tummy | **exactly 3: lightest tummy, middle body, darkest head; NO other markings** |

Disable incompatible patterns; if colour count invalidates a choice, choose valid visible fallback. Do not allow Plain on multi-colour pigs. Natural edges, no rectangular clipping; stable perceptual lightness ordering. **The older creator brief allowing 4–5 Snow Tummy colours is obsolete.** Eye colour/size independent, whole animal size uniform; exact eye palette and limits can follow existing source until user adjusts. Naming required; identity, name and appearance permanently fixed after confirmation. Preview and cancel free. Confirmed adoption saves once, cannot charge twice, no purchases when insufficient funds or cap reached.

## 6. Demand/care loop and economy
Bubbles appear over individual guinea pigs with symbols showing what they want. Multiple pigs can request different things at the same time; more guinea pigs means more demands. Individual preferences affect frequency; general feeding boosts happiness. Keep demand indicators legible without crowding. User asked for exactly six demand types:

| Demand | Mechanic |
|---|---|
| Throne | Carry requesting pig to free throne in throne room, place it there. |
| Dandelion | Gather leaf (not flower) from garden/park, deliver to pig. |
| Grass | Gather garden/park grass and feed it. |
| Carrot | Harvest carrot in garden patch, bring to requesting pig. |
| Cushion | Carry pig to a dented cushion in guinea pig room, put it down. |
| Groom | Collect brush from guinea pig room table; reusable in inventory; brush pig. Repo design specifies coloured grooming effects floating to ground. Player performs grooming, not pig. |

Successful completion removes bubble, increases happiness, reward **0.5 guinea coin** each. Happy squeak/popcorn reaction is suitable presentation, exact timing/tuning open. Pig positions retained when carrying, setting down, or crossing doors. Loose pigs wander indoors and outdoors and occasionally cross interior doors. Simultaneous demand timers, preference weights and happiness balance must be playtested. No real-world food/animal care guidance implied.

**Economy:** use integer half-coin units: 0 at start, reward +1 unit, buy −20 units (=10 displayed coins), 20 completed requests per new pig if starting from zero. Walk to wire mesh crate in shop → creator → confirm → carry new pig home. Preserve individual ID and nonblank name. Save purchase and balance atomically; never award repeatedly, spend on previews/cancel, or lose coins on failure.

## 7. Animation architecture
Five reusable behaviours for all nine fur families (45 state/style combinations): **walk, rest, eat (empty mouth), sleep, popcorn jump**. Reuse the same movement **for every possible colour and marking combination**; no per-colour sprite production. Food remains a separate attached overlay; grooming is the Perkin's action. These archives recover real multi-frame GIFs and static reference sheets, but not a verified ready-to-import 45-state set. Some are earlier style variants, some have mismatched markings, geometry, backgrounds, sizes or frame counts. Use the approved newer realistic style. A row of frames is not an animation; actual frame playback must be checked. The corrected scruffy popcorn GIF is included.

Production plan: inspect first/last and all frames; classify style/motion and choose best candidate; ensure transparent background, register frames to a shared ground pivot, create separately aligned per-frame fur/skin/eye/paw masks; coordinate stable markings with body motion, prevent flicker (particularly spots); preserve light/shade detail; mirror left travel where feasible; handle scale uniformly; test Mint + Turquoise Speckled Abyssinian, a five-colour patterned pig and Snow Tummy across every state. Build one style fully before extending. Missing layer data and movement variants must be newly created; do not claim current GIFs already solve these.

## 8. Asset transfer and how to use it
Companion archives:
- **GuineaPig_Land_01_World_and_Items.zip**: selected world scene candidates, alternatives, demand symbols and item art, MASTER_ASSET_INVENTORY.csv and JSON (all archives).
- **GuineaPig_Land_02_Animations.zip**: realistic walking candidates, eating/chewing, resting and sleeping candidates, popcorn GIFs, static sequence sheets and alternatives. Original filenames retained. Generic files have unique directories so they cannot overwrite one another.
- **GuineaPig_Land_03_Creator_References.zip**: original Perkin and guinea pig creator visuals, fur/pattern/colour design charts, coat examples, old creator reference ZIPs and historical instructions. These are visual references, not working code; latest working versions live in GitHub.

Recovery and integrity check: 124 original files (22 world/items, 70 animation candidates and sheets, 32 creator references/briefs); 71 multi-frame image files across all archives including pond assets. All three ZIPs passed CRC checks, and every archived original matched its recorded SHA-256.

No edits to original image bytes. The repository manifest includes archive/path, exact recovered original name, SHA-256, byte length, format, dimensions, frame count and provisional classification. Thumbnail review was performed to separate likely location, item, animation and creator assets. It did not constitute a full per-frame motion, acceptance or provenance audit. Some reference illustrations are explicitly old/rejected examples; do not promote them to production. The dandelion bubble currently shows a flower in the six-icon sheet, whereas requested item art is a leaf: update that symbol before release. Keep originals for comparison.

Unrecoverable historical attachment: `guinea_pig_creator_prototype.html` (content missing) — superseded by working repository creators, still request re-upload if needed. The two old creator ZIPs both contain visual guides rather than executable HTML. This is a substantial recovery of accessible artwork, not a guarantee that every earlier image or downloadable file from the original chat survived. Excludes unrelated Fellwell maps/games, pixel/hamster drafts and food-baked animation versions where identified; prefer the empty-mouth set. No audio, complete Perkin sprite animations, full animation masks, collisions, production inventory UI, Steam store art or export build was supplied as final. No claim of Steam release rights; audit asset provenance before public distribution.

## 9. Recommended next stages (do not restart)
1. Clone/open current repo; live playtest the world menu, movement, carrot route, reward and saves. Run the repository verification script. Record exact repo commit, results and gaps.
2. Extract recovered archives **outside** production asset tree initially. Audit image candidates vs current repository assets/checksums, select approved revisions with user and update ASSET_MANIFEST. Prepare painted room backdrops and navigation (house entrance, three rooms + outside, garden) using original artwork. Preserve current code.
3. Restore interactive Perkin creator parity in Godot. Add onboarding for three random named guinea pigs with zero balance. Test save/reload, permanent identity and multiple independent worlds.
4. Integrate room transitions, collisions, target movement, item collection and deliveries; prove six behaviours and exactly-once care reward. Include pet wandering and simultaneous requests.
5. Port guinea-pig menu parity; connect mesh crate and purchase flow. Test all 14 patterns/1–5 colours, 9 fur styles, purchases and cap, cancel and insufficient funds.
6. Implement aligned masks/reusable animation families and Perkin layered movement; visual compare to art and test full range. Garden/park pond animation constrained to water. Iterate on layout, UI readability and density near 50 pigs.
7. Add user-confirmed audio, accessibility, settings, save versioning/backup, distribution materials. Export and playtest standalone Godot builds on Windows/macOS as chosen and prepare Steam submission. No Steam SDK or store submission is part of this transfer.

### Decisions to ask about later (not silently final)
Exact movement/camera/projection, room scale and collision geometry, portable save design, hunger and preference timings, happiness tuning, inventory display, available throne/cushion capacity, park activities, user-facing controls and audio. Keep request pacing gentle and test with large collections. Existing art and stated rules override generic suggestions.

## 10. Acceptance tests before calling the game playable
- New world opens random fully formed Perkin; independent size sliders preserve anatomy; each category works; chosen person persists across rooms.
- Three free random pigs require names; zero coins at new game; separate world saves cannot affect one another.
- Map only Home/Park/Pet Shop; all doors and returns work; garden and field accessible. Camera doesn't sway with pond animation.
- All six demands can be completed via physical actions at the proper places; multiple pigs tracked individually; invalid care does not pay.
- Every completion adds exactly 0.5 once, including after save/load. Twenty completions buys one pig; charge only on successful confirm, no duplication or identity edits.
- Every selected fur colour visible; invalid patterns disabled; correct Patch and exactly-three Snow Tummy, no square clipping; all nine silhouettes and five states look consistent. No baked food in eating cycle.
- Test full collection up to present 50 cap, performance, saves, load/cancel, menu, controls and standalone packaging. Review every animation visually and log known limitations.
