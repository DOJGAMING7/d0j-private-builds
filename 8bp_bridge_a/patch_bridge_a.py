#!/usr/bin/env python3
"""Idempotent Phase A bridge patch for the fresh 8BP 56.34.0 decode.

Only EightBallPoolApplication.onCreate is changed. AndroidManifest.xml, resources,
native libraries and all game assets remain byte-identical to the original APK.
"""
import os

ROOT = os.path.dirname(os.path.abspath(__file__))
DECODED = os.path.join(ROOT, "decoded")
APP_SMALI = os.path.join(DECODED, "smali_classes4/com/miniclip/eightballpool/EightBallPoolApplication.smali")

HOOK = '''    :try_start_d0j_bridge
    invoke-static {p0}, Lcom/d0j/bridge/D0JBridge;->init(Landroid/content/Context;)V
    :try_end_d0j_bridge
    .catch Ljava/lang/Throwable; {:try_start_d0j_bridge .. :try_end_d0j_bridge} :catch_d0j_bridge

    goto :goto_d0j_bridge_after

    :catch_d0j_bridge
    move-exception v0

    :goto_d0j_bridge_after
'''

ANCHOR = '''.method public onCreate()V
    .locals 2

'''


def main():
    s = open(APP_SMALI, encoding="utf-8").read()
    if "Lcom/d0j/bridge/D0JBridge;->init" in s:
        print("application: already patched")
        return
    if ANCHOR not in s:
        raise SystemExit("onCreate anchor not found")
    s = s.replace(ANCHOR, ANCHOR + HOOK, 1)
    open(APP_SMALI, "w", encoding="utf-8").write(s)
    print("application: added guarded D0JBridge.init")


if __name__ == "__main__":
    main()
