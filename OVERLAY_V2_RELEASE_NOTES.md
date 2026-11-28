# D0J Engine - Overlay v2 (in-panel tabs)

The floating SNAKE panel now has real tabs. Buttons switch content inside the panel instead of redirecting to the client.

## Tabs
- **STATUS** — overlay mode, target game, hosting state, script state, refresh.
- **LINES** — mini local pool table with `RUN ALL LINES` / `CLEAR LINES`.
- **MENU** — `GRANT OVERLAY PERMISSION` (opens Android overlay settings), `OPEN FULL CLIENT`, `CLOSE PANEL`.
- **AUTO** — local simulated autoplay start/stop.
- **X** — close panel.

Drag the `SNAKE · OVERLAY v2` title to move the panel.

## Setup
Install over the current build. Overlay permission is already granted from v1; if not, use MENU > GRANT OVERLAY PERMISSION. Then press START SESSION.

## Limits
Local/simulated only. No real game state, no input injection, no in-window hosting.

Signed with apksigner v1 + v2 + v3.
