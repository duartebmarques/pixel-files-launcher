#!/bin/bash
# Build + sign Files launcher APK. Needs: aapt, smali, apksigner, android-framework-res (Debian). Output: build/files-launcher.apk
set -euo pipefail
cd "$(dirname "$0")"; rm -rf build; mkdir -p build
KS=${KS:-$HOME/.android/p11-launcher.jks}
[ -f "$KS" ] || keytool -genkeypair -keystore "$KS" -storepass android -keypass android -alias key -keyalg RSA -keysize 2048 -validity 36500 -dname "CN=P11 Files Launcher" >/dev/null 2>&1
smali assemble -a 30 smali -o build/classes.dex
aapt package -f -M AndroidManifest.xml -S res -I /usr/share/android-framework-res/framework-res.apk -F build/unaligned.apk
(cd build && aapt add unaligned.apk classes.dex >/dev/null)
cp build/unaligned.apk build/files-launcher.apk
apksigner sign --ks "$KS" --ks-pass pass:android --ks-key-alias key build/files-launcher.apk
apksigner verify build/files-launcher.apk && echo "OK build/files-launcher.apk"
