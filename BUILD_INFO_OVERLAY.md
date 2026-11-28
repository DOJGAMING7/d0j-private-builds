# D0J Engine - Phase 1 Overlay fallback

Direct download:
https://github.com/DOJGAMING7/d0j-private-builds/releases/download/p1-overlay/D0J-ENGINE-P1-OVERLAY.apk

Release page:
https://github.com/DOJGAMING7/d0j-private-builds/releases/tag/p1-overlay

Filename: D0J-ENGINE-P1-OVERLAY.apk
SHA-256: 9908d0be2fdd0b8322fb5782c9398a1351965b29112949813a71eb76ee1c35a2
Signatures: v1=true, v2=true, v3=true (apksigner 36.0.0)

Built by GitHub Actions: .github/workflows/build-overlay.yml
Base: exact Phase 1 APK already tested by user (DEX + native libs preserved)
Added: SYSTEM_ALERT_WINDOW permission, D0JOverlayService (classes6.dex),
launchGame smali hook, overlay-mode JS launch flow.

One-time setup: Android Settings → Apps → D0J EnGine → Display over other apps → Allow.
Then press START SESSION in the client.
