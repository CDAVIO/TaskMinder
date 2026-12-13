#!/bin/bash
# Installs the latest TaskMinder release into Applications and opens it.
#   curl -fsSL https://raw.githubusercontent.com/CDAVIO/TaskMinder/main/install.sh | bash
set -euo pipefail

URL="https://github.com/CDAVIO/TaskMinder/releases/latest/download/TaskMinder.dmg"
DEST="/Applications"

fail() { echo "TaskMinder was not installed: $1" >&2; exit 1; }

[ "$(uname -s)" = "Darwin" ] || fail "it runs on macOS only."
case "$(uname -m)" in arm64|x86_64) ;; *) fail "this Mac is not supported." ;; esac
MAJOR="$(sw_vers -productVersion | cut -d. -f1)"
[ "$MAJOR" -ge 14 ] || fail "it needs macOS 14 or later."
[ -w "$DEST" ] || fail "this account cannot write to $DEST."

TMP="$(mktemp -d)"
MNT="$TMP/volume"
cleanup() {
  hdiutil detach -quiet "$MNT" 2>/dev/null || true
  rm -rf "$TMP"
}
trap cleanup EXIT

echo "Downloading TaskMinder..."
curl -fL --progress-bar "$URL" -o "$TMP/TaskMinder.dmg" || fail "the download failed."

mkdir "$MNT"
hdiutil attach -nobrowse -readonly -quiet -mountpoint "$MNT" "$TMP/TaskMinder.dmg" || fail "the disk image could not be opened."
[ -d "$MNT/TaskMinder.app" ] || fail "the disk image does not contain TaskMinder."
codesign --verify --deep --strict "$MNT/TaskMinder.app" || fail "the app did not pass its signature check."

echo "Installing into $DEST..."
pkill -x TaskMinder 2>/dev/null && sleep 1 || true
rm -rf "$DEST/TaskMinder.app"
ditto "$MNT/TaskMinder.app" "$DEST/TaskMinder.app"

VERSION="$(/usr/libexec/PlistBuddy -c 'Print :CFBundleShortVersionString' "$DEST/TaskMinder.app/Contents/Info.plist")"
open "$DEST/TaskMinder.app"
echo "TaskMinder $VERSION is installed and running. Look for it in your menu bar."
