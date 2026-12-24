#!/usr/bin/env python3
"""Checks an archive for the mistakes App Store Connect refuses after the upload.

Usage: scripts/check-archive.py <Gameboxd.xcarchive>
"""
import pathlib
import plistlib
import struct
import sys

app = next(pathlib.Path(sys.argv[1]).glob("Products/Applications/*.app"))
info = plistlib.loads((app / "Info.plist").read_bytes())
failed = False


def check(label, ok):
    global failed
    failed = failed or not ok
    print(f"{'ok  ' if ok else '::error::'} {label}")


def has_alpha(png):
    """Colour type is byte 25 of a PNG: 4 and 6 carry an alpha channel."""
    return struct.unpack("B", png.read_bytes()[25:26])[0] in (4, 6)


check(f"display name: {info.get('CFBundleDisplayName')}", info.get("CFBundleDisplayName") == "Kwestd")
check(f"version {info.get('CFBundleShortVersionString')} ({info.get('CFBundleVersion')})",
      bool(info.get("CFBundleShortVersionString") and info.get("CFBundleVersion")))
check("encryption answered", info.get("ITSAppUsesNonExemptEncryption") is False)
check("iPhone only", info.get("UIDeviceFamily") == [1])
check("launch screen", "UILaunchScreen" in info)
check("app icon", "CFBundleIcons" in info)
check("privacy manifest", (app / "PrivacyInfo.xcprivacy").exists())
for font in info.get("UIAppFonts", []):
    check(f"font {font}", (app / font).exists())
for language in ("en", "fr"):
    check(f"{language} texts", (app / f"{language}.lproj/Localizable.strings").exists())

widgets = list(app.glob("PlugIns/*.appex"))
check("widget included", len(widgets) == 1)
for widget in widgets:
    extension = plistlib.loads((widget / "Info.plist").read_bytes())
    check("widget identifier starts with the app's", extension["CFBundleIdentifier"].startswith(info["CFBundleIdentifier"] + "."))
    for key in ("CFBundleShortVersionString", "CFBundleVersion"):
        check(f"widget has the app's {key}", extension.get(key) == info.get(key))

binary = (app / info["CFBundleExecutable"]).read_bytes()
check("no demo shelf in the binary", b"debugDemoShelf" not in binary)

icons = pathlib.Path(__file__).resolve().parent.parent / "Gameboxd/Assets.xcassets/AppIcon.appiconset"
for icon in sorted(icons.glob("*.png")):
    check(f"no transparency in {icon.name}", not has_alpha(icon))
sys.exit(failed)
