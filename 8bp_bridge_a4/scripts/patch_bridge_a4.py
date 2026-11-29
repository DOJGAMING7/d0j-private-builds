#!/usr/bin/env python3
"""A4: add one guarded D0JBridge.init call to 56.35.0 application onCreate.

Operates on a copy of the OG classes3 decode. No manifest, resources, native
libraries, or game logic are changed by this patch.
"""
import os
import shutil

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
SRC = os.path.join(ROOT, "og3_smali")
DST = os.path.join(ROOT, "patched3_smali")
APP = os.path.join(DST, "com", "miniclip", "eightballpool", "EightBallPoolApplication.smali")

HOOK = """    :try_start_d0j_bridge
    invoke-static {p0}, Lcom/d0j/bridge/D0JBridge;->init(Landroid/content/Context;)V
    :try_end_d0j_bridge
    .catch Ljava/lang/Throwable; {:try_start_d0j_bridge .. :try_end_d0j_bridge} :catch_d0j_bridge

    goto :goto_d0j_bridge_after

    :catch_d0j_bridge
    move-exception v0

    :goto_d0j_bridge_after
"""

ANCHOR = "    invoke-super {p0}, Landroidx/multidex/MultiDexApplication;->onCreate()V\n"


def main():
    if not os.path.isdir(DST):
        shutil.copytree(SRC, DST)
    s = open(APP, encoding="utf-8").read()
    if "Lcom/d0j/bridge/D0JBridge;->init" in s:
        print("application: already patched")
        return
    if ANCHOR not in s:
        raise SystemExit("onCreate anchor not found")
    s = s.replace(ANCHOR, ANCHOR + HOOK, 1)
    open(APP, "w", encoding="utf-8").write(s)
    print("application: added guarded D0JBridge.init")


if __name__ == "__main__":
    main()
