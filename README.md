# pixel-files-launcher

Puts the system **Files** app (`com.google.android.documentsui`) back in the Pixel app drawer.

Pixel phones ship DocumentsUI with its launcher entry (`com.android.documentsui.LauncherActivity`) disabled, so the app is
reachable only through *Settings → Storage → Documents*. Since Android 14, `adb shell pm enable` can't re-enable another app's
component (`SecurityException: Shell cannot change component state`) without root.

This is a ~3 KB app with no permissions and no UI: tapping its "Files" icon starts DocumentsUI's exported
`com.android.documentsui.files.FilesActivity` and exits. It's useful because DocumentsUI is the file browser that shows
document providers such as the Android Terminal's Linux VM files (`com.android.virtualization.terminal/.GuestDocumentsProvider`).

Tested on a Pixel 11 (Android 16 kernel, DocumentsUI version 17).

## Install
Download `files-launcher.apk` from Releases and open it, or run `adb install files-launcher.apk`.

## Build
No Android SDK is needed. On Debian/Ubuntu (works on arm64, including the Android Terminal VM):
```sh
sudo apt install aapt apksigner android-framework-res libsmali-java
./build.sh          # -> build/files-launcher.apk (creates a signing key at ~/.android/p11-launcher.jks if missing)
```
The code is a single smali class: `smali/com/p11/fileslauncher/Launch.smali`.

## Uninstall
`adb uninstall com.p11.fileslauncher`, or long-press the icon and choose Uninstall.
