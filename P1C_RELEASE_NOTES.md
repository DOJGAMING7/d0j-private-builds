# P1c isolation probe — source stamp file restored

Diagnostic build. Not a final bridge. No hook, no bridge dex, no dex changes.

## Purpose

P1 and P1b both black-screened. P1c tests the last non-certificate difference:
the `stamp-cert-sha256` file that apksigner 36 strips but the working example
keeps.

## What is inside

Untouched example APK, re-signed with our D0J key (alias `CERT`) using
apksigner 29, which preserves `stamp-cert-sha256` as a normal entry.

Verified against the example:

- no added entries
- no removed entries
- no changed non-signature entries
- `stamp-cert-sha256` byte-identical
- signature files are `META-INF/CERT.RSA` and `CERT.SF`
- modern apksigner 36 verifies v1 + v2 + v3

SHA-256: `85ab9aa42f7eb07d453d93bdf0847a35dcbacc9387a1f38d4a84aa540dbd358c`

## What to check

1. Uninstall current 8BP, install P1c.
2. Launch, wait 60 seconds.
3. Reply with one word:
   - `NORMAL` — opens and stays open
   - `LOOP` — black screen / restart / closes

No bridge button in P1c.

## What the answer means

- `NORMAL` → the stamp file was the trigger. Rebuild A5 with apksigner 29 + alias `CERT`.
- `LOOP` → the check is certificate-digest based. Next step is native analysis
  to find and patch the expected certificate digest.
