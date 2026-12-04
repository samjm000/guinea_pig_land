# Progress — 2026-12-04

Consolidated current Perkin maker and Natural Coats guinea pig creator, embedded offline versions, raster assets and original reference brief. Preserved the old grey fur atlas separately as superseded, not approved production art. No explicitly rejected artwork was identified in the available local files.

Godot 4 project scaffold added for handover; it does not implement the game. Existing artwork and prototype behaviour were not redesigned. Fellwell downloads were excluded at the user's explicit request.

Verification: run scripts/verify.cjs for the current result. Earlier tests covered 396 outfit/size combinations, 10,000 Perkin randomisations, 1,000 guinea pig randomisations and 40,800 coat boundary samples. Live visual checks and Godot runtime validation remain outstanding.

Recovery limitation: accessible New game idea history provided recent handover messages and two attachments (the already recovered creator brief ZIP and an incomplete HTML page). No additional production maps or animation files were exposed. Missing work is recorded in TASKS.md and ASSET_MANIFEST.md.

## Development baseline

Baseline commit `26c1c48`. The editable and self-contained browser creators, raster inventory, reference brief and Godot entry scene were reviewed. Perkin has a movement room that repositions a static character composition and a prototype pet interaction. The guinea pig creator has a still preview, local collection, purchase confirmation and simulated care rewards. The Godot entry scene is a handover label.

- **Node v26.14.0:** `node scripts/verify.cjs` passed. It checked 19 raster hashes, both offline script bundles, 396 outfit and extreme-size combinations, 10,000 Perkin randomisations, 1,000 guinea pig randomisations, pattern and purchase rules, and 40,800 coat boundary samples.
- **Godot 4.7.2:** `godot --headless --path . --quit-after 5` exited successfully with the standard user-data directory available.
- **Visual and interactive coverage:** Browser access timed out. Rendered creator appearance, offline interaction and browser save behaviour still need a live pass. The headless Godot run checked startup of the scaffold.
- **Scope:** This baseline records the latest gameplay and asset requirements in [GAME_DESIGN.md](GAME_DESIGN.md) and [ASSET_MANIFEST.md](ASSET_MANIFEST.md). [TASKS.md](TASKS.md) orders the Godot port and production work.

## First playable Godot route

The main scene now opens the guinea pig room and a garden layout preview. Walk the Perkin to the garden, harvest a carrot and return to feed the requesting pig. The route saves the harvested carrot and completed request, raises happiness, and awards exactly one half-coin unit. The Perkin uses a fixed layered outfit with procedural boot motion. Both browser creators remain available for creator parity work. Godot onboarding, full creator parity, pig movement and production animation remain open.

Godot 4.7.2 imported and launched the scene. A scripted route check exercised movement, proximity, harvest, delivery, happiness and save reloads before and after delivery. The indoor scene was rendered and inspected. The garden is a layout blockout, and the walking motion still needs a live visual playtest. `node scripts/verify.cjs` passed.

## World menu and saves

The game opens to a painted main menu with named world creation and loading. The pause menu can resume, save the current world or save and return to the title. World saves preserve location, inventory and request completion independently. The earlier single-route save can be copied once into a world. The carrot route now supports clicking a named target to walk there and interact when the Perkin arrives, alongside keyboard movement and nearby interaction.

Godot 4.7.2 rendered the main menu for visual review. A scripted check created two independent worlds, paused and saved, restored location and inventory, completed the carrot route through the click-target logic, and checked one-time import. Full live playtesting remains open.

## Resume here

Open `project.godot` in Godot 4 and press F5. Create a named world, play the carrot request, then use **Save and return to menu** and reload it. Use a second world to check that progress stays independent. The next development step is a live playtest of movement and menu flow, followed by the incremental Perkin creator port and three-starter onboarding. See [TASKS.md](TASKS.md) for the remaining game and release work.
