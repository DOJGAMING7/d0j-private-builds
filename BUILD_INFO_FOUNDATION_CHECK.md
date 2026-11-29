# Step 1 Foundation Check - build info

- Tag: `p1-foundation-check`
- Workflow: `.github/workflows/build-foundation-check.yml`
- APK: `D0J-ENGINE-P1-FOUNDATION-CHECK.apk`
- Script: `prediction-lines.js` v3.0.0, hash `ea78fba42aa9a253e549e52b960dd71d70e1a0a703ed9905a992714d7976b2f9`
- Overlay: v3 service + `D0JFoundation` helper in `classes6.dex`
- Client bundle: independent pocket display (`$d0jPocketFix`)
- Signing: v1 + v2 + v3
- 8 Ball Pool: original, unpatched, untouched

## Test path
SET tab -> `RUN FOUNDATION CHECK` -> report shown + copied to clipboard.
Expected: Step 1 foundation PASS, device gates `1/2`, Step 2 `PENDING`.

LINES tab: `Show pockets` at top, `POCKET` chip next to the logo.
Expected: `SHOW LINES OFF + POCKET ON` = pocket circles only; `POCKET OFF` = no pocket circles, lines remain.
