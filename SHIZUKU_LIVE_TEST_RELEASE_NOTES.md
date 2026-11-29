# D0J Engine - Shizuku Live Screen Test

This build keeps the accepted v3 menu, the independent pocket display and the Foundation Check. It adds a **visible Shizuku control-layer test**.

## What is new

- Shizuku / Sui provider bundled into the overlay dex.
- `D0JShizuku` helper reports status, permission, shell and screenshot capability.
- **SET → Shizuku / Live Screen** panel:
  - `OPEN SHIZUKU`
  - `REQUEST SHIZUKU`
  - `TEST SHELL` — runs `id` as Shizuku shell/root and prints the result.
  - `CAPTURE 8BP` — runs `screencap -p` and draws the real screen inside the panel.
- Foundation Check now includes `SHIZUKU`, `SHIZUKU PERMISSION`, `SHELL INPUT`, `SCREENCAP` and an honest `VM MEMORY: NOT ATTEMPTED` line.

## How to see it working

1. Install Shizuku from https://shizuku.rikka.app/download/ .
2. Start Shizuku. On stock Android 17, use **Wireless debugging** → developer options → pair; then press Start in Shizuku. No root required.
3. Open Shizuku → **Applications** → allow **D0J EnGine**.
4. Open D0J EnGine → START SESSION → tap the floating logo → **SET**.
5. The Shizuku section should read `SHELL (adb)` and `GRANTED`.
6. Press **TEST SHELL**. Expected: `PASS · exit=0 · uid=2000(shell) ...`.
7. Launch 8 Ball Pool, return to the floating logo → **SET** → **CAPTURE 8BP**. Expected: a live screenshot thumbnail appears in the panel with `WxH · ... bytes`.

If the screenshot is black, the game likely uses a secure surface; the shell route still works but visual detection will not.

## Honest limits

- This is **not** live 8BP memory reading and not auto-shoot.
- No root is required for shell mode. Root/Sui is optional and higher risk.
- VM memory remains `NOT ATTEMPTED`; Android 17 hidden-API attach is still blocked without root.
- Server-side validation and account bans cannot be removed by this build.
- 8 Ball Pool APK is NOT modified. Signed with apksigner v1 + v2 + v3.
