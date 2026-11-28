import pathlib
import zipfile

root = pathlib.Path(__file__).resolve().parent.parent
unsigned = root.parent / "out" / "unsigned.apk"
dex = root / "classes6.dex"
out = root.parent / "out" / "with_overlay.apk"
assert unsigned.exists(), "unsigned APK missing"
assert dex.exists(), "overlay dex missing"
with zipfile.ZipFile(unsigned, "r") as zin, zipfile.ZipFile(out, "w") as zout:
    for info in zin.infolist():
        zout.writestr(info, zin.read(info.filename))
    zout.writestr("classes6.dex", dex.read_bytes())
print("added classes6.dex to", out)
