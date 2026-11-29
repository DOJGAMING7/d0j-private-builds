#!/usr/bin/env python3
"""Surgically build the Phase A bridge APK from the untouched OG APK."""
import os
import zipfile

ORIG = "/data/user/0/ai.antigem/files/home/.antigem/uploads/734c2910985943a5/8BP.apk"
OUT = "/data/user/0/ai.antigem/files/usr/tmp/opencode/8bp-bridge-a-unsigned.apk"
CLASSES4 = "/data/user/0/ai.antigem/files/usr/tmp/opencode/8bp-classes4-patched.dex"
BRIDGE_DEX = "/data/user/0/ai.antigem/files/home/projects/coding_test/_analysis/8bp_56.34.0_bridge/dexout/classes.dex"

DROP_PREFIX = ("META-INF/MANIFEST.MF",)


def is_signature(name):
    if name in DROP_PREFIX:
        return True
    upper = name.upper()
    return upper.startswith("META-INF/") and (
        upper.endswith(".SF") or upper.endswith(".RSA") or upper.endswith(".DSA") or upper.endswith(".EC")
    )


def main():
    with zipfile.ZipFile(ORIG, "r") as zin, zipfile.ZipFile(OUT, "w") as zout:
        names = set(zin.namelist())
        if "classes18.dex" in names:
            raise SystemExit("original already has classes18.dex")
        for info in zin.infolist():
            if is_signature(info.filename):
                continue
            data = zin.read(info.filename)
            if info.filename == "classes4.dex":
                data = open(CLASSES4, "rb").read()
            zi = zipfile.ZipInfo(info.filename, date_time=info.date_time)
            zi.compress_type = info.compress_type
            zi.external_attr = info.external_attr
            zi.internal_attr = info.internal_attr
            zi.create_system = info.create_system
            zi.comment = info.comment
            zout.writestr(zi, data)
        zi = zipfile.ZipInfo("classes18.dex", date_time=(1981, 1, 1, 1, 1, 1))
        zi.compress_type = zipfile.ZIP_STORED
        zi.external_attr = 0o644 << 16
        # 4-byte align the stored dex data offset with a small local extra field.
        base = 30 + len(zi.filename.encode("utf-8"))
        pad = (-zout.fp.tell() - base) % 4
        zi.extra = b"\x00" * pad
        zout.writestr(zi, open(BRIDGE_DEX, "rb").read())
    print("wrote", OUT)


if __name__ == "__main__":
    main()
