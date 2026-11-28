# D0J Engine - Overlay v3

The floating menu now mirrors the client's real **SNAKE ENGINE** mod menu with all 6 tabs, the real SNAKE logo as a draggable floating icon, and direct quick-toggle chips.

## What is new
- Floating **SNAKE logo** icon — tap to open the menu, drag to move (position saved).
- Draggable menu panel with header + collapse X.
- All 6 real tabs: **STAT / AUTO / 8BP / LINES / QUEUE / SET**.
- Every control writes the same `config_*` keys used by the client and future Phase 2 scripts.
- Quick chips next to the logo: **AUTO / QUEUE / LINES**. Long-press a chip to hide it.
- Mini local line preview in the LINES tab.

## Cheats / controls included
- **Status:** LAUNCH 8BP, RUN TEST, STOP, LINE TEST, quick-test result.
- **Auto:** Enable auto play, Pro Fast / Pro Player / Fast Mode, Failed break, RUN RATIMODA, live-auto request.
- **8 Ball:** Prioritize 9th ball, Paralysis opponent turn, Clean up shot, Golden shot target 1/2/3/4.
- **Lines:** Show lines, Keep lines after shot, Power lock, power, spin, line/guide opacity, RUN ALL LINES, live-lines request.
- **Queue:** Auto queue, ONE / SESSION / INFINITE, match limit, delay, jitter, retries, stop on manual, table selection.
- **Settings:** table profile, permission shortcuts, notification/auto-stop toggles, clean-build info.

## Honest status
This build is the **frontend control layer**. Toggles save real state, but autoplay scripts are still being written in Phase 2. Autoplay is **not claimed working yet**. Overlay remains local/simulated; it does not read or modify real 8 Ball Pool state.

Signed with apksigner v1 + v2 + v3.
