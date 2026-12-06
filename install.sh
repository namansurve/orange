#!/bin/bash
# Installs Orange. Friends run this one line in Terminal:
#   curl -fsSL https://raw.githubusercontent.com/namansurve/orange/main/install.sh | bash
# Downloading with curl (not a browser) means macOS shows no warning,
# and Orange's built-in tools run straight away. Updates come by themselves.
set -euo pipefail

URL="${ORANGE_ZIP_URL:-https://github.com/namansurve/orange/releases/latest/download/Orange.zip}"
DEST="${ORANGE_DEST:-/Applications}"

if [ "$(uname -m)" != "arm64" ]; then
    echo "Sorry, Orange needs a Mac with Apple silicon (M1 or later)."; exit 1
fi
if [ "$(sw_vers -productVersion | cut -d. -f1)" -lt 14 ]; then
    echo "Sorry, Orange needs macOS 14 Sonoma or later."; exit 1
fi
if [ ! -w "$DEST" ]; then
    DEST="$HOME/Applications"
    mkdir -p "$DEST"
fi

TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT

echo "Downloading Orange..."
curl -fL --progress-bar "$URL" -o "$TMP/Orange.zip"
ditto -x -k "$TMP/Orange.zip" "$TMP"
[ -d "$TMP/Orange.app" ] || { echo "The download looks broken. Try again in a minute."; exit 1; }

[ -n "${ORANGE_TEST:-}" ] || pkill -x Orange 2>/dev/null || true   # quit the old copy first
rm -rf "$DEST/Orange.app"
ditto "$TMP/Orange.app" "$DEST/Orange.app"
xattr -dr com.apple.quarantine "$DEST/Orange.app" 2>/dev/null || true

echo "Orange is in $DEST. Look for the orange in your menu bar."
[ -n "${ORANGE_TEST:-}" ] || open "$DEST/Orange.app"
