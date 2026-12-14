#!/bin/bash
# Downloads AppsFlyer iOS SDK's static AppsFlyerLib.xcframework and keeps only its two iOS slices (no Mac Catalyst,
# macOS or tvOS slices: those hold symlinks, which break when the extension is copied through Windows).
# Writes source/third_party/AppsFlyerLib.xcframework (headers to compile src/ios) and iOSSourceFromMac/AppsFlyerLib.zip
# (what GameMaker puts in the game's Xcode project, next to GMAppsFlyer.zip). Run on a Mac (needs curl, unzip, plutil).
set -euo pipefail
VERSION="${1:-7.1.0}"
HERE="$(cd "$(dirname "$0")" && pwd)"
EXT="$HERE/../../source/GMAppsFlyer_gml/extensions/GMAppsFlyer"
TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT
curl -fsSL -o "$TMP/af.zip" "https://github.com/AppsFlyerSDK/AppsFlyerFramework/releases/download/$VERSION/AppsFlyerLib.xcframework.zip"
(cd "$TMP" && unzip -q af.zip)
X="$TMP/AppsFlyerLib.xcframework"
for d in "$X"/*/; do
  case "$(basename "$d")" in ios-arm64|ios-arm64_x86_64-simulator) ;; *) rm -rf "$d" ;; esac
done
# Drop the removed slices from Info.plist (AvailableLibraries is an array: delete from the end)
n=$(plutil -extract AvailableLibraries raw -o - "$X/Info.plist")
for ((i=n-1; i>=0; i--)); do
  id=$(plutil -extract "AvailableLibraries.$i.LibraryIdentifier" raw -o - "$X/Info.plist")
  case "$id" in ios-arm64|ios-arm64_x86_64-simulator) ;; *) plutil -remove "AvailableLibraries.$i" "$X/Info.plist" ;; esac
done
if find "$X" -type l | grep -q .; then echo "symlinks left in $X" >&2; exit 1; fi
rm -rf "$EXT/source/third_party/AppsFlyerLib.xcframework"
cp -R "$X" "$EXT/source/third_party/"
mkdir -p "$EXT/iOSSourceFromMac"
rm -f "$EXT/iOSSourceFromMac/AppsFlyerLib.zip"
(cd "$TMP" && zip -qry "$EXT/iOSSourceFromMac/AppsFlyerLib.zip" AppsFlyerLib.xcframework)
echo "AppsFlyerLib.xcframework $VERSION -> $EXT/source/third_party and $EXT/iOSSourceFromMac/AppsFlyerLib.zip"
plutil -p "$EXT/source/third_party/AppsFlyerLib.xcframework/Info.plist" | grep LibraryIdentifier
