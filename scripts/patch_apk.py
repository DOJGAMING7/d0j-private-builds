import pathlib
import zipfile

root = pathlib.Path(__file__).resolve().parent.parent
src = root / "base" / "D0J-ENGINE-V1-base.apk"
patched = root / "patch" / "index-CKjWSdhI.js"
out = root / "out" / "unsigned.apk"
target = "assets/public/assets/index-CKjWSdhI.js"

out.parent.mkdir(parents=True, exist_ok=True)
data = patched.read_bytes()
assert b"IN-WINDOW HOSTING ACTIVE" in data, "patched frontend marker missing"
assert b"HASH_UNAVAILABLE" in data, "script registry marker missing"

replaced = 0
with zipfile.ZipFile(src, "r") as zin, zipfile.ZipFile(out, "w") as zout:
    for info in zin.infolist():
        payload = zin.read(info.filename)
        if info.filename == target:
            payload = data
            replaced += 1
        zout.writestr(info, payload)

assert replaced == 1, "expected exactly one patch target, got %d" % replaced
print("patched=%d target=%s bytes=%d" % (replaced, target, len(data)))
