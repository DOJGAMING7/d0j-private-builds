# D0J 8BP Bridge A3 — guest-mode sign-in test

Single build. No Shizuku, no root, no ptrace, no native library edits, no autoplay.

## Why A3 exists

The A2 bug report proved the crash was **not Appdome**:

- A2 pid `13960` died at `11-29 11:11:44.232`
- `isKilledByAm=false`, `reason=null`, no Java fatal exception, no native tombstone
- death followed `GamesResolutionActivity` / Play Games `SignInActivity`

The untouched original APK showed the same `EXIT_SELF` after Play Games sign-in:

- original pid `22125` died at `11-29 11:16:07.176`
- `ApplicationExitInfo reason=1 (EXIT_SELF)`
- also after the same Play Games sign-in flow

A3 therefore changes only the automatic Google Play Games sign-in path. Use a
Miniclip account; Play Games sign-in is skipped at startup.

## Base

- Original 8 Ball Pool 56.34.0 / 4064
- Original SHA-256: `17f603cb2f2f221c740bbab0e0e38661f4411c6d3ba9d5c5d245dd6933d58eba`
- Patched SHA-256: `6d1d1331c1e57fa7301a378ed481e946feeb0ff01282f7b9791e5dda06ea1fcb`
- Signer: `CN=D0J 8BP Bridge` — uninstall original first.
- Signature: v1 + v2 + v3 verified.

## Changed

- `classes4.dex`:
  - one guarded `D0JBridge.init(context)` call in `EightBallPoolApplication.onCreate`
  - `MCGooglePlayGames.init(Activity)` no longer calls `GamesSignInClient.signIn()` at startup;
    it marks the activity registered and stays in guest mode.
- `classes14.dex`: A2 Java-only Appdome verdict neutralization (unchanged from A2):
  - `jQjgD7.n0wag9(...)` → no threat toast
  - `jQjgD7.lT3HZ0(...)` → no delayed toast
  - `jQjgD7.qaEcg1(...)` → no Java kill
  - `qjAfI6.qaEcg1(...)`, `eSwVq9()`, `vNa5j1()`, `zciaN6()` → no kill/restart paths
- `classes18.dex`: bridge implementation.

## Not changed

- AndroidManifest.xml — byte-identical
- resources.arsc — byte-identical
- all native libraries — byte-identical
- all other APK entries — byte-identical, except signing metadata removed/replaced by apksigner.

No `libloader.so` edits. No `kill/_exit` NOPs. No security-string patching.

## Expected

- Game boots past 60 seconds.
- No Play Games sign-in prompt.
- No `Security Threat Detected by App` toast.
- Small `D0J BRIDGE` button works.
- `HELLO`, `PING`, `GET_CAPS`, `GET_TABLE`, `GET_SCREEN` answer.

## Still not included

- No real ball/pocket/cue state.
- No aim, power, spin or shot injection.
- No autoplay.
- No server bypass.

## Stop rule

If A3 still self-exits, restore `8BP_original.apk` and stop the patched-APK route.
