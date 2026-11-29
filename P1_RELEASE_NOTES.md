# P1 isolation probe — re-signed example only

Diagnostic build. Not a final bridge. No hook, no bridge dex, no dex changes.

## Purpose

A5 self-exits in a loop from a native anti-tamper verdict. The untouched example
works. P1 changes only the signing to find out whether re-signing is the trigger.

## What is inside

The attached example patched APK, byte-for-byte identical except:

- re-signed with `CN=D0J 8BP Bridge` (v1 + v2 + v3)
- `stamp-cert-sha256` removed by apksigner during re-signing

Verified identical to the example: all dex files, AndroidManifest.xml,
resources, and all native libraries including `libbolt.so`.

SHA-256: `f619eae67ddec6db73510648ab316ab377ca3a6ef0d3b9846bbdae0c196444af`

## What to check

1. Uninstall current 8BP, install P1.
2. Launch and wait 60 seconds.
3. Report only:
   - `NORMAL` — game opens and stays open
   - `LOOP` — black screen / rapid restart / closes immediately

Do not look for the bridge button. It is not in P1.

## Why this matters

- `NORMAL` → signing is fine; the trigger is our hook or bridge dex. Next: P2/P3.
- `LOOP` → signing is the trigger; need a different injection route.
