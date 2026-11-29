#!/bin/sh
# Compile our bridge source into classes.dex with the same socket and token as A3.
set -e
ROOT=/data/user/0/ai.antigem/files/home/projects/coding_test/_analysis/8bp_56.35.0_bridge
SDK=/data/user/0/ai.antigem/files/usr/var/lib/proot-distro/containers/ubuntu/rootfs/root/android-sdk
AJAR="$SDK/platforms/android-36/android.jar"
D8="$SDK/cmdline-tools/latest/bin/d8"

rm -rf "$ROOT/classes_a4" "$ROOT/dexout_bridge"
mkdir -p "$ROOT/classes_a4" "$ROOT/dexout_bridge" "$ROOT/dexout"
javac -nowarn -source 8 -target 8 -cp "$AJAR" -d "$ROOT/classes_a4" \
  "$ROOT/src/com/d0j/bridge/D0JBridge.java"

sh "$D8" --lib "$AJAR" --min-api 23 --output "$ROOT/dexout_bridge" \
  "$ROOT"/classes_a4/com/d0j/bridge/*.class
cp "$ROOT/dexout_bridge/classes.dex" "$ROOT/dexout/classes.dex"
