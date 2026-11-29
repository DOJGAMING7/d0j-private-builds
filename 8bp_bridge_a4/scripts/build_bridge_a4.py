#!/usr/bin/env python3
"""Build A4 from the attached working example base.

The example APK is OG 56.35.0 plus only:
  - classes14.dex: loads libbolt.so before the protected library
  - classes18.dex: their cheat menu/client
  - three arm64 native libs

This build keeps the bolt survival patch and native libs byte-identical,
replaces their cheat classes18.dex with our bridge dex, and replaces
classes3.dex with our one-hook copy. Nothing else is changed.
"""
import os
import zipfile

EXAMPLE = "/data/user/0/ai.antigem/files/home/.antigem/uploads/c9e370bf6fc04f55/8BP_EXAMPLE-PATCHED.apk"
OUT = "/data/user/0/ai.antigem/files/usr/tmp/opencode/8bp-bridge-a4-unsigned.apk"
ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
CLASSES3 = os.path.join(ROOT, "dexout", "classes3.dex")
BRIDGE_DEX = os.path.join(ROOT, "dexout", "classes.dex")
REPLACE = {
    "classes3.dex": CLASSES3,
    "classes18.dex": BRIDGE_DEX,
}


def is_signature(name):
    upper = name.upper()
    if name == "META-INF/MANIFEST.MF":
        return True
    return upper.startswith("META-INF/") and (
        upper.endswith(".SF") or upper.endswith(".RSA")
        or upper.endswith(".DSA") or upper.endswith(".EC")
    )


def add_entry(zout, name, data, compress_type, date_time, external_attr,
              internal_attr=0, create_system=3, align=4):
    zi = zipfile.ZipInfo(name, date_time=date_time)
    zi.compress_type = compress_type
    zi.external_attr = external_attr
    zi.internal_attr = internal_attr
    zi.create_system = create_system
    if compress_type == zipfile.ZIP_STORED:
        base = 30 + len(name.encode("utf-8"))
        pad = (-zout.fp.tell() - base) % align
        zi.extra = b"\x00" * pad
    else:
        zi.extra = b""
    zout.writestr(zi, data)


def main():
    with zipfile.ZipFile(EXAMPLE, "r") as zin, zipfile.ZipFile(OUT, "w") as zout:
        for info in zin.infolist():
            name = info.filename
            if is_signature(name):
                continue
            data = open(REPLACE[name], "rb").read() if name in REPLACE else zin.read(name)
            align = 4096 if name.startswith("lib/") and info.compress_type == zipfile.ZIP_STORED else 4
            add_entry(
                zout, name, data, info.compress_type, info.date_time,
                info.external_attr, info.internal_attr, info.create_system, align,
            )
    print("wrote", OUT)


if __name__ == "__main__":
    main()
