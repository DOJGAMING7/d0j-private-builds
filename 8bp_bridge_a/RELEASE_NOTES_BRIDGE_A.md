# D0J 8BP Bridge A — Phase A proof

Single build. No Shizuku, no root, no ptrace, no VM memory edits, no autoplay.

## What this APK is

Patched 8 Ball Pool 56.34.0 with a local-only bridge inside the game process.

- Same package: `com.miniclip.eightballpool`
- Same version: `56.34.0` / `4064`
- Original attached APK SHA-256: `17f603cb2f2f221c740bbab0e0e38661f4411c6d3ba9d5c5d245dd6933d58eba`
- Patched APK SHA-256: `99613981b7b027206d2a680a2e71b812a6222d85060152960c35edbe7f8a76f6`
- Signer: `CN=D0J 8BP Bridge` — different from original, so uninstall original first.
- Signature: v1 + v2 + v3 verified.

## What changed

Only two dex changes:

1. `classes4.dex`: one guarded call added at the start of `EightBallPoolApplication.onCreate()`:
   `D0JBridge.init(context)` inside try/catch. If it fails, the game continues.
2. `classes18.dex`: new `com.d0j.bridge` classes.

Everything else is byte-identical to the original APK:

- AndroidManifest.xml
- resources.arsc
- all native libraries, including the encrypted `libgame-...so`
- all game assets

No Appdome verdict/kill/toast patches were applied.

## What you can see

Launch the game. A small `D0J BRIDGE` button appears at the top-left of the game window.

Tap it to see:

- `HELLO` — bridge build, game version, pid and uid.
- `PING` — bridge alive.
- `GET_CAPS` — transport and enabled capabilities.
- `GET_TABLE` — honestly reports `UNEXPOSED_NATIVE`; balls/pockets/cue are empty in Phase A.
- `SCAN_CLASSES` — loaded class names containing ball/pocket/cue/table for future reverse engineering.

Tap `GET_SCREEN` inside that dialog to capture the live game window with Android `PixelCopy` and display it in the dialog. If the game surface blocks capture, the exact error is shown.

## Honest limits

- This is a bridge/screen proof, not autoplay.
- No ball detection yet.
- No aim, power, spin or shot injection.
- No server bypass.
- If the game blocks the bridge or crashes, restore the original APK immediately.

## Restore point

`8BP_original.apk` SHA-256: `17f603cb2f2f221c740bbab0e0e38661f4411c6d3ba9d5c5d245dd6933d58eba`
