# D0J 8BP Bridge A4 — bolt survival patch + bridge

Single build. No Shizuku, no root, no ptrace, no autoplay.

## Why A4 exists

The attached example patched client showed the exact survival difference:

- only `classes14.dex` changed versus clean OG `56.35.0`
- that change adds `System.loadLibrary("bolt")` before the protected library load
- the original catch block calls `Process.killProcess(myPid())` when that load fails
- this silent self-exit matches our A3 `EXIT_SELF` with no tombstone

A3 had no Google prompt but still died because it did not address this path.

## Base

Attached example patched APK, which is OG `56.35.0` plus only:

- `classes14.dex`: bolt load patch
- `classes18.dex`: their cheat menu/client
- `lib/arm64-v8a/libbolt.so`, `libnmmp.so`, `libnmmvm.so`

Clean OG SHA-256: `cb7d591318c0b23b9d84caf766ee219b68bb68d3958aadf0e66e5e505303db34`
Example SHA-256: `8da58978d496e0dc6f96b5e8094b2c8a7f21baeaf13be41cf0d49e67d186065f`
A4 SHA-256: `9c9568308305624e0ca212879fb3510d8e302a5977b5f907a3d39e136d09ccbb`

Game: `com.miniclip.eightballpool` `56.35.0` / `4077`.

## Changed in A4 versus the example

- `classes3.dex`: one guarded `D0JBridge.init(context)` call in
  `EightBallPoolApplication.onCreate`
- `classes18.dex`: their cheat/client dex replaced entirely by our bridge dex
- re-signed with `CN=D0J 8BP Bridge`

Their cheat menu and inbuilt client classes are gone. The only classes in
`classes18.dex` are `com.d0j.bridge.D0JBridge*`.

## Kept from the example

- `classes14.dex` bolt loader patch — byte-identical
- `libbolt.so`, `libnmmp.so`, `libnmmvm.so` — byte-identical
- AndroidManifest.xml, resources, all other entries — byte-identical

No manifest/resource edits. No native library was modified by us.

## Expected

- game stays open past 60 seconds
- no `Security Threat Detected by App` toast
- small `D0J BRIDGE` button works
- `HELLO`, `PING`, `GET_CAPS`, `GET_TABLE`, `GET_SCREEN` answer
- `GET_SCREEN` shows a real JPEG thumbnail

## Still not included

- real ball/pocket/cue state (`GET_TABLE` still `UNEXPOSED_NATIVE`)
- aim, power, spin, shot injection
- autoplay

## Device steps

1. Uninstall current 8BP — different signer.
2. Install A4.
3. Open D0J Engine and start the session/overlay.
4. Launch 8 Ball Pool and log in with your Miniclip account.
5. Wait 60 seconds.
6. Tap `D0J BRIDGE`, then `GET_SCREEN`.

## Stop rule

If A4 still self-exits, restore OG and stop the patched-client route.
