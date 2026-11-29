#!/usr/bin/env python3
"""P1 isolation probe: untouched example APK, only re-signed by us.

No hook. No bridge dex. No dex changes at all.
Tests whether our re-signing / stamp removal is the native verdict trigger.
"""
import os
import zipfile

EXAMPLE = "/data/user/0/ai.antigem/files/home/.antigem/uploads/c9e370bf6fc04f55/8BP_EXAMPLE-PATCHED.apk"
OUT = "/data/user/0/ai.antigem/files/usr/tmp/opencode/8bp-probe-p1-unsigned.apk"


def is_signature(name):
    upper = name.upper()
    if name == "META-INF/MANIFEST.MF":
        return True
    return upper.startswith("META-INF/") and (
        upper.endswith(".SF") or upper.endswith(".RSA")
        or upper.endswith(".DSA") or upper.endswith(".EC")
    )


def main():
    with zipfile.ZipFile(EXAMPLE, "r") as zin, zipfile.ZipFile(OUT, "w") as zout:
        for info in zin.infolist():
            if is_signature(info.filename):
                continue
            data = zin.read(info.filename)
            zi = zipfile.ZipInfo(info.filename, date_time=info.date_time)
            zi.compress_type = info.compress_type
            zi.external_attr = info.external_attr
            zi.internal_attr = info.internal_attr
            zi.create_system = info.create_system
            if info.compress_type == zipfile.ZIP_STORED:
                align = 4096 if info.filename.startswith("lib/") else 4
                base = 30 + len(info.filename.encode("utf-8"))
                zi.extra = b"\x00" * ((-zout.fp.tell() - base) % align)
            zout.writestr(zi, data)
    with zipfile.ZipFile(OUT) as z:
        print("stamp before sign:", "stamp-cert-sha256" in z.namelist())
    print("wrote", OUT)


if __name__ == "__main__":
    main()
