#!/bin/bash
# Prepares the App Store version on this Mac and checks it. Sends it to TestFlight
# only with --send.
#
#   ./scripts/testflight.sh          archive and check, nothing leaves the Mac
#   ./scripts/testflight.sh --send   the same, then upload to App Store Connect
#
# Signing uses the Apple account already set up in Xcode, and the project's team.
# The app must exist in App Store Connect before the first upload.
set -euo pipefail
cd "$(dirname "$0")/.."

send=false
case "${1:-}" in
  "") ;;
  --send) send=true ;;
  *) echo "Usage: $0 [--send]" >&2; exit 2 ;;
esac

[ -f Secrets.xcconfig ] || { echo "Secrets.xcconfig is missing: games couldn't be found in the app." >&2; exit 1; }
if [ -n "$(git status --porcelain --untracked-files=no)" ]; then
  echo "Some files have changes that aren't committed:" >&2
  git status --short --untracked-files=no >&2
  exit 1
fi

# Apple wants a higher build number each time: the number of commits only goes up on main.
build=$(git rev-list --count HEAD)
team=$(sed -n 's/.*DEVELOPMENT_TEAM = \([A-Z0-9]*\);.*/\1/p' Gameboxd.xcodeproj/project.pbxproj | head -1)
out="build/testflight-$build"
archive="$out/Kwestd.xcarchive"
rm -rf "$out"
mkdir -p "$out"

echo "Preparing build $build (a few minutes)…"
if ! xcodebuild archive \
  -project Gameboxd.xcodeproj \
  -scheme Gameboxd \
  -destination 'generic/platform=iOS' \
  -archivePath "$archive" \
  -allowProvisioningUpdates \
  CURRENT_PROJECT_VERSION="$build" > "$out/archive.log" 2>&1; then
  grep -E "error:" "$out/archive.log" | sort -u | head -20 >&2 || true
  echo "The archive failed. Full log: $out/archive.log" >&2
  exit 1
fi
python3 scripts/check-archive.py "$archive"

if ! $send; then
  echo "Build $build is ready. Nothing was sent. To send it: $0 --send"
  exit 0
fi

cat > "$out/upload.plist" <<PLIST
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0">
<dict>
	<key>method</key><string>app-store-connect</string>
	<key>destination</key><string>upload</string>
	<key>signingStyle</key><string>automatic</string>
	<key>teamID</key><string>$team</string>
	<key>manageAppVersionAndBuildNumber</key><false/>
</dict>
</plist>
PLIST
echo "Sending build $build to App Store Connect…"
if ! xcodebuild -exportArchive \
  -archivePath "$archive" \
  -exportOptionsPlist "$out/upload.plist" \
  -exportPath "$out/export" \
  -allowProvisioningUpdates > "$out/upload.log" 2>&1; then
  grep -iE "error" "$out/upload.log" | sort -u | head -20 >&2 || true
  echo "The upload failed. Full log: $out/upload.log" >&2
  exit 1
fi
echo "Build $build sent. Apple processes it for a few minutes before it appears in TestFlight."
