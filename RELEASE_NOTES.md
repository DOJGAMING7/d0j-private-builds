# D0J Engine - Phase 1 (GitHub signed build)

This APK was rebuilt on GitHub Actions and signed with **apksigner** using
APK Signature Scheme v1 + v2 + v3. The previous local build was v1-only and
Android rejected it because the app targets SDK 34.

## What is inside
- Phase 1 Steps 1-3 (exact hosting diagnostics, frontend completion, verified script registry)
- Native libraries and DEX from the original working client are unchanged
- Only `assets/public/assets/index-CKjWSdhI.js` was replaced with the patched frontend

## Verify after download
Use apksigner: it should report v1=true, v2=true, v3=true.
