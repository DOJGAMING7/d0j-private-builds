# D0J Engine - Phase 1 - GitHub signed build

Direct download:
https://github.com/DOJGAMING7/d0j-private-builds/releases/download/p1-github-signed/D0J-ENGINE-P1-GITHUB-SIGNED.apk

Release page:
https://github.com/DOJGAMING7/d0j-private-builds/releases/tag/p1-github-signed

Filename: D0J-ENGINE-P1-GITHUB-SIGNED.apk
SHA-256: 82722f68da66e622af49ea7d324bed07307c09c6e3cc153a312bf662fab37224
Signer cert SHA-256: 84CCDAE4724DBD4A0A87CC7FD0793AE2A13C68264F25CF87EB3E63D8A2DCC1F9
Signatures: v1=true, v2=true, v3=true (verified with apksigner 36.0.0)

Build method: GitHub Actions (.github/workflows/build.yml)
- Original working APK is the base (DEX + native libs unchanged)
- Only assets/public/assets/index-CKjWSdhI.js replaced with patched frontend
- zipalign -p -f 4, then apksigner sign v1+v2+v3, minSdk 22

Why the previous APK failed to install:
- It was signed with jarsigner only (v1). targetSdk 34 requires v2+.
- apksigner verify reported: "Target SDK version 34 requires a minimum of signature scheme v2".

Contents: Phase 1 Steps 1-3 (hosting diagnostics, frontend completion, verified script registry).
