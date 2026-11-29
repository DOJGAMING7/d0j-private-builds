# D0J 8BP Bridge A5 — corrected bolt + bridge build

Single build. No Shizuku, no root, no ptrace, no autoplay.

## Why A5 exists

A4 went black because it replaced `classes18.dex`. In the example client that
dex contains **491 required AndroidX/support/Material classes**, not only the
cheat menu. Removing it broke the UI.

A5 keeps `classes18.dex` byte-identical and adds our bridge as a new dex.

## Base

Attached example patched APK (`56.35.0` / `4077`):

- `classes14.dex`: bolt loader patch — kept
- `classes18.dex`: 491 required classes + their client — kept byte-identical
- `libbolt.so`, `libnmmp.so`, `libnmmvm.so` — kept byte-identical

Clean OG SHA-256: `cb7d591318c0b23b9d84caf766ee219b68bb68d3958aadf0e66e5e505303db34`
Example SHA-256: `8da58978d496e0dc6f96b5e8094b2c8a7f21baeaf13be41cf0d49e67d186065f`
A5 SHA-256: `d02912ff261bff5ed05e406a6fd4d0e4dee7c5a657839cb320cc903c4b4fa873`

## Changed versus example

- `classes3.dex`: one guarded `D0JBridge.init(context)` call in
  `EightBallPoolApplication.onCreate`
- `classes19.dex`: new dex containing only `com.d0j.bridge.D0JBridge*`
- re-signed with `CN=D0J 8BP Bridge`

No manifest or resource edits. No native library was modified by us.

## Expected

- normal game screen, not black
- game stays open past 60 seconds
- small `D0J BRIDGE` button works
- `HELLO`, `PING`, `GET_CAPS`, `GET_TABLE`, `GET_SCREEN` answer
- `GET_SCREEN` shows a real JPEG thumbnail

## Still not included

- real ball/pocket/cue state — `GET_TABLE` is still `UNEXPOSED_NATIVE`
- aim, power, spin, shot injection
- autoplay

## Device steps

1. Uninstall current 8BP — different signer.
2. Install A5.
3. Open D0J Engine, start session/overlay.
4. Launch 8 Ball Pool and log in with your Miniclip test account.
5. Wait 60 seconds.
6. Tap `D0J BRIDGE`, then `GET_SCREEN`.

## Stop rule

If A5 is black or still self-exits, restore OG and stop the patched-client route.
