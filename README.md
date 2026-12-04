# GuineaPig Land

Preserved painted artwork and working creators, consolidated for Godot 4 development in VS Code/Codex. Intended future release: a standalone game under Stellax Games. This is a handover, not a completed Steam game.

## Try the existing creators
Open **prototypes/open-and-play/OPEN-ME.html** in your browser. Both creators include all their artwork and code; no server or installation is needed. Local saves are specific to the browser and file location.

Editable versions: prototypes/perkin (run node server.cjs, localhost:4173) and prototypes/guinea-pig (run node server.cjs, localhost:4174). These are separate browser prototypes, not yet ported to Godot.

## Continue development
Clone this repository, open it in VS Code, and read AGENTS.md, GAME_DESIGN.md, ASSET_MANIFEST.md and TASKS.md. Import project.godot in Godot 4. The Godot scene is only a handover screen.

## Verify
Run node scripts/verify.cjs. Requires Node.js, no packages. Checks assets, packaged HTML dependencies and existing creator tests. Visual acceptance remains outstanding.

Current assets are in assets/. Prototype asset copies are intentional to preserve their working relative paths. references/ contains guides, not production sprites. archive/ contains superseded artwork. ASSET_MANIFEST.json records SHA-256 and provenance.

No Fellwell assets are included: the user explicitly requested they stay separate. No license for third parties or Steam release readiness is implied. Review artwork provenance and distribution rights before release.
