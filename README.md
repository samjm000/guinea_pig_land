# GuineaPig Land

GuineaPig Land is in development as a standalone Godot 4 game under Stellax Games. The first playable Godot scene follows a guinea pig's request for a carrot.

## Play the Godot carrot route

Import `project.godot` in Godot 4 and press F5. Choose **New world** to name and start a world or **Load world** to resume a saved one.

Walk with WASD, the arrow keys or by clicking the floor. Press E near the Garden marker, vegetable patch or guinea pig to interact. Clicking a named target walks the Perkin there and interacts when they arrive.

Press Esc or click **Menu** to pause. **Save world** saves your location and progress. **Save and return to menu** also closes the world. Harvest and delivery save automatically. Named worlds live in `user://worlds`. If you played the earlier carrot route, the main menu offers a one-time copy of that progress into a named world.

The route uses a fixed Perkin outfit, a still guinea pig and a temporary garden layout.

## Try the existing creators
Open **prototypes/open-and-play/OPEN-ME.html** in your browser. Both creators include all their artwork and code; no server or installation is needed. Local saves are specific to the browser and file location.

Editable versions: prototypes/perkin (run node server.cjs, localhost:4173) and prototypes/guinea-pig (run node server.cjs, localhost:4174). These are separate browser prototypes, not yet ported to Godot.

## Continue development
Clone this repository, open it in VS Code, and read AGENTS.md, GAME_DESIGN.md, ASSET_MANIFEST.md and TASKS.md.

## Verify
Run node scripts/verify.cjs. Requires Node.js, no packages. Checks assets, packaged HTML dependencies and existing creator tests. Visual acceptance remains outstanding.

Current assets are in assets/. Prototype asset copies are intentional to preserve their working relative paths. references/ contains guides, not production sprites. archive/ contains superseded artwork. ASSET_MANIFEST.json records SHA-256 and provenance.

No Fellwell assets are included: the user explicitly requested they stay separate. No license for third parties or Steam release readiness is implied. Review artwork provenance and distribution rights before release.
