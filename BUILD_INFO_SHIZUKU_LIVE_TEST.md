# Shizuku Live Screen Test - build info

- Tag: `p1-shizuku-live-test`
- Workflow: `.github/workflows/build-shizuku-live-test.yml`
- APK: `D0J-ENGINE-P1-SHIZUKU-LIVE-TEST.apk`
- Overlay: v3 + Foundation Check + Shizuku bridge in `classes6.dex`
- Shizuku API: 13.1.5 (api, provider, aidl, shared)
- Provider authority: `com.d0j.engine.shizuku`
- Early init: `D0JApp.onCreate` → `D0JShizuku.init(context)`
- Signing: v1 + v2 + v3
- 8 Ball Pool: original, unpatched, untouched

## Visible proof path

SET tab → `TEST SHELL` → `PASS · exit=0 · uid=2000(shell) ...`  
8BP foreground → SET → `CAPTURE 8BP` → live screenshot thumbnail in panel.

## Result contract

- Shizuku absent: `NONE (install Shizuku)`.
- Shizuku installed but not started: `WAITING (start Shizuku)`.
- ADB shell mode: `SHELL (adb)`, permission `GRANTED` after approval.
- Root/Sui mode: `ROOT`, permission `GRANTED`.
- VM memory always `NOT ATTEMPTED` in this build.
