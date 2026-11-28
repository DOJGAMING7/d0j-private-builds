# D0J Engine - Phase 2 Step 1: Prediction Lines v3

Upgrades only the bundled `prediction-lines.js` script to v3.0.0 and updates its registry hash. The 8 Ball Pool APK is NOT modified.

## What the script now does
- Reads the local/demo table snapshot: 600x900, ball radius 11, 6 pockets, 3 object balls (#1, #9, #2). Supports up to 15 measured balls without inventing coordinates.
- **Prediction lines:** one best shot per active ball via `planShots` + `predict`, with cue path, ghost ball and target→pocket path.
- **Show pockets:** `showPockets` on = pocket highlight included on each line; off = hidden while line geometry stays intact.
- **Auto-adjust table:** derives geometry from the snapshot; auto-selects the best pocket; adjusts power by cut angle and cue distance; adjusts spin by cut side; maps points into an optional calibration rect; records the selected table profile.

## How to run
Client menu → LINES → `RUN ALL LINES`. Expected log: `D0J LINE TEST: PASS (3/3 lines, 0 shots, simulated)`.

## Honest limits
Local/simulated only. No live 8BP state, no input injection, no server bypass. The overlay v3 `RUN ALL LINES` button still only queues a request; overlay-to-script wiring is a later step.

Signed with apksigner v1 + v2 + v3.
