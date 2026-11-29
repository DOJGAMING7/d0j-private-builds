# D0J Engine - Step 1 Foundation Check

This build keeps the accepted floating v3 menu and adds two foundation fixes.

## Changes
- **Pocket display is independent:** `Show pockets` ON now draws pocket highlights even when `Show lines` is OFF. Turning pockets OFF no longer hides the aim/target lines.
- **POCKET quick chip:** tap toggles pockets, long-press hides the chip.
- **`RUN FOUNDATION CHECK`** in the overlay **SET** tab. It writes a scrollable report in the panel and copies it to the clipboard.

## Foundation report checks
- Overlay permission (SYSTEM_ALERT_WINDOW)
- Original 8 Ball Pool installed
- `config_*` keys present and writable
- `prediction-lines.js` asset present
- Script SHA-256 matches `index.json` (no `script hash mismatch`)
- v3.0.0 script markers
- Auto pocket / auto power / auto spin geometry markers
- `last_crash` clean
- Overlay service alive
- Device gates reported honestly (`1/2` on Android 17; VM hooks blocked)
- Step 2 checks: `PENDING — not built yet`

The helper (`D0JFoundation`) accepts appended checks, so Step 2 can add its own report lines without rebuilding the menu.

## Honest limits
- This is still local/simulated geometry. No live 8BP ball positions, no input injection, no server bypass.
- Pocket positions remain demo-table positions. Real 8BP pockets require measured bindings in Step 2.
- Overlay `RUN ALL LINES` still only queues a request; the client LINES tab runs the script.

8 Ball Pool is NOT modified. Signed with apksigner v1 + v2 + v3.
