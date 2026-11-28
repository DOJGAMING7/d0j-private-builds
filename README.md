# D0J private builds

GitHub Actions rebuilds the Phase 1 client from the original working APK plus
the patched frontend asset, then aligns and signs it with apksigner (v1+v2+v3).

Trigger: Actions -> "Build signed D0J Engine P1 APK" -> Run workflow.
