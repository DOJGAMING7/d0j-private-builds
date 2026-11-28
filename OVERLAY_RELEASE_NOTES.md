# D0J Engine - Phase 1 Overlay fallback

In-window hosting is blocked on Android 17 (`ActivityManager$4` no longer has
`mInstance`). This build draws the SNAKE rail as a system overlay above the
externally launched 8 Ball Pool instead.

## Setup (one time)
1. Install this APK over the current client.
2. Open the client, go to Settings, find **Enable overlay**, and allow
   "Display over other apps" for D0J EnGine.
3. Press **START SESSION**. 8 Ball Pool opens normally and the floating SNAKE
   menu appears above it. Drag the SNAKE title to move the panel.

## What works
- External launch of 8 Ball Pool.
- Floating SNAKE rail: STATUS, LINES, AUTOPLAY, MENU, X CLOSE.
- Local simulated line preview and script engine.
- Exact status: `OVERLAY MODE ACTIVE ...`.

## Limits
- No in-window hosting, no hidden-API hooks.
- Cannot read or modify real 8 Ball Pool state on a stock device.
- Overlay and scripts are local/simulated only.

Signed with apksigner v1 + v2 + v3.
