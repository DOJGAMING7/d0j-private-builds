#!/usr/bin/env python3
"""Surgically build A3 from the untouched OG APK.

Replaces classes4.dex (bridge hook + guest-mode sign-in patch), classes14.dex
(A2 Java verdict neutralization), and adds classes18.dex (bridge). Manifest,
resources, native libs and all other entries stay byte-identical.
"""
import os
import zipfile

ORIG = "/data/user/0/ai.antigem/files/home/.antigem/uploads/734c2910985943a5/8BP.apk"
OUT = "/data/user/0/ai.antigem/files/usr/tmp/opencode/8bp-bridge-a3-unsigned.apk"
ROOT = os.path.dirname(os.path.abspath(__file__))
REPLACE = {
    "classes4.dex": os.path.join(ROOT, "dexout_a3/classes4.dex"),
    "classes14.dex": os.path.join(ROOT, "dexout_a3/classes14.dex"),
}
BRIDGE_DEX = os.path.join(ROOT, "dexout/classes.dex")


def is_signature(name):
    upper = name.upper()
    return name == "META-INF/MANIFEST.MF" or (
        upper.startswith("META-INF/")
        and (upper.endswith(".SF") or upper.endswith(".RSA") or upper.endswith(".DSA") or upper.endswith(".EC"))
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
            if info.filename in REPLACE:
                data = open(REPLACE[info.filename], "rb").read()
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
        base = 30 + len(zi.filename.encode("utf-8"))
        zi.extra = b"\x00" * ((-zout.fp.tell() - base) % 4)
        zout.writestr(zi, open(BRIDGE_DEX, "rb").read())
    print("wrote", OUT)


if __name__ == "__main__":
    main()
