# D0J 8BP Bridge A2 — Appdome verdict test

Single build. No Shizuku, no root, no ptrace, no native library edits, no autoplay.

## Base

- Original 8 Ball Pool 56.34.0 / 4064
- Original SHA-256: `17f603cb2f2f221c740bbab0e0e38661f4411c6d3ba9d5c5d245dd6933d58eba`
- Patched SHA-256: `c80a1b0da52a1f422367f99cee6ea5b526aa236175bc541687598124b194ef3f`
- Signer: `CN=D0J 8BP Bridge` — uninstall original first.
- Signature: v1 + v2 + v3 verified.

## Changed

- `classes4.dex`: one guarded `D0JBridge.init(context)` call in `EightBallPoolApplication.onCreate`.
- `classes14.dex`: Java-side Appdome verdict neutralization only:
  - `jQjgD7.n0wag9(...)` → no threat toast
  - `jQjgD7.lT3HZ0(...)` → no delayed toast
  - `jQjgD7.qaEcg1(...)` → no Java kill
  - `qjAfI6.qaEcg1(...)`, `eSwVq9()`, `vNa5j1()`, `zciaN6()` → no kill/restart paths
- `classes18.dex`: bridge implementation.

## Not changed

- AndroidManifest.xml — byte-identical
- resources.arsc — byte-identical
- all native libraries — byte-identical
- all other APK entries — byte-identical

No `libloader.so` edits. No `kill/_exit` NOPs. No security-string patching.

## Expected

- Game boots past 30 seconds.
- No `Security Threat Detected by App` toast.
- Small `D0J BRIDGE` button works.
- `HELLO`, `PING`, `GET_CAPS`, `GET_TABLE`, `SCAN_CLASSES` answer.
- `GET_SCREEN` shows a live screenshot or an honest error.

## Still not included

- No real ball/pocket/cue state.
- No aim, power, spin or shot injection.
- No autoplay.
- No server bypass.

## Stop rule

If A2 still shows the Appdome threat toast or crashes, stop this route and restore `8BP_original.apk`.
