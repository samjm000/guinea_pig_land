# Development handover

Read GAME_DESIGN.md, ASSET_MANIFEST.md, TASKS.md and PROGRESS.md before changes. Preserve working prototypes and painted raster artwork. Do not redesign, replace with simplified SVG, or claim animations exist when they do not.

- Current rules override historical reference charts/briefs. Snow Tummy is exactly THREE colours, with NO extra markings.
- Keep Fellwell assets separate; do not import them.
- Treat references as reference artwork, not completed UI or animation assets. Superseded files stay in archive/. Do not label an asset approved without explicit evidence.
- Use integer half-coin units: purchase 20 units, care reward 1 unit. No charge for preview, cancel or starters.
- Keep head/hands/feet fixed width in the Perkin size controls. Preserve cuff/neck fixes and face-clear Long waves.
- Keep every selected fur colour represented, without adding white. Keep markings stable and natural; no square-cell clipping.
- Test relevant logic with node scripts/verify.cjs; render and visually inspect changes when browser/Godot access is available. Report verification limits.
- The Godot project is a scaffold. Port incrementally from the browser implementations; do not overwrite them with unfinished ports.
- Do not commit credentials, build caches, or unrelated user files.
