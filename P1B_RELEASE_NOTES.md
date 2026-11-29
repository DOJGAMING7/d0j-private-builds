# P1b isolation probe — CERT signature names restored

Diagnostic build. Not a final bridge. No hook, no bridge dex, no dex changes.

## Purpose

P1 (signature files named `D0J8BP.RSA`/`.SF`) still black-screened. P1b tests
whether the native check opens the standard `META-INF/CERT.RSA` path.

## What is inside

Untouched example APK, re-signed with the same D0J key but with key alias
`CERT`, so the signature files are named exactly like the example:

- `META-INF/CERT.RSA`
- `META-INF/CERT.SF`

Everything else is byte-identical to the example except `stamp-cert-sha256`,
which apksigner removes when re-signing.

Verified: all dex files, resources, manifest and native libs unchanged.

SHA-256: `70444860e7cf8c0610b2470b4f55e214f88a8c4f8d67dcb9bc8abf91d6a0b7ae`

## What to check

1. Uninstall current 8BP, install P1b.
2. Launch, wait 60 seconds.
3. Report only:
   - `NORMAL` — game opens and stays open
   - `LOOP` — black screen / restart / closes

No bridge button in P1b.

## What the answer means

- `NORMAL` → signature filename was the trigger. Next: rebuild A5 with alias `CERT`.
- `LOOP` → filename is not it; remaining variables are the missing source stamp
  and the certificate digest. Next: P1c with source stamp.
