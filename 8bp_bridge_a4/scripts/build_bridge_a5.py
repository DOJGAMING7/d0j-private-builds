#!/usr/bin/env python3
"""Build A5 from the attached working example base.

A4 failed because it replaced classes18.dex, which in the example also holds
491 required AndroidX/support classes. A5 keeps classes18.dex untouched and
adds our bridge as a new classes19.dex.

Only changes versus the example:
  - classes3.dex: one guarded D0JBridge.init hook
  - classes19.dex: our bridge implementation (new dex)
  - signing metadata
"""
import os
import zipfile

EXAMPLE = "/data/user/0/ai.antigem/files/home/.antigem/uploads/c9e370bf6fc04f55/8BP_EXAMPLE-PATCHED.apk"
OUT = "/data/user/0/ai.antigem/files/usr/tmp/opencode/8bp-bridge-a5-unsigned.apk"
ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
CLASSES3 = os.path.join(ROOT, "dexout", "classes3.dex")
BRIDGE_DEX = os.path.join(ROOT, "dexout", "classes.dex")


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
            data = open(CLASSES3, "rb").read() if name == "classes3.dex" else zin.read(name)
            align = 4096 if name.startswith("lib/") and info.compress_type == zipfile.ZIP_STORED else 4
            add_entry(
                zout, name, data, info.compress_type, info.date_time,
                info.external_attr, info.internal_attr, info.create_system, align,
            )

        # Bridge as a new dex; classes18.dex from the example stays intact.
        zi = zipfile.ZipInfo("classes19.dex", date_time=(1981, 1, 1, 1, 1, 1))
        zi.compress_type = zipfile.ZIP_STORED
        zi.external_attr = 0o644 << 16
        base = 30 + len(zi.filename.encode("utf-8"))
        zi.extra = b"\x00" * ((-zout.fp.tell() - base) % 4)
        zout.writestr(zi, open(BRIDGE_DEX, "rb").read())
    print("wrote", OUT)


if __name__ == "__main__":
    main()
