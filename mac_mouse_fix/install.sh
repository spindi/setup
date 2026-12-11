#!/bin/bash
# Install Mac Mouse Fix and copy this folder's config into place.
# The config is copied, not linked: Mac Mouse Fix rewrites the file when settings change.
# After changing settings in the app, copy it back here with:
#   plutil -convert xml1 -o config.plist "$HOME/Library/Application Support/com.nuebling.mac-mouse-fix/config.plist"
set -euo pipefail
HERE="$(cd "$(dirname "$0")" && pwd)"
DEST="$HOME/Library/Application Support/com.nuebling.mac-mouse-fix"

brew install --cask mac-mouse-fix

# Stop the helper so it doesn't overwrite the config while it's replaced.
pkill -x "Mac Mouse Fix Helper" 2>/dev/null || true

mkdir -p "$DEST"
cp "$HERE/config.plist" "$DEST/config.plist"
echo "Copied config to $DEST"

open -a "Mac Mouse Fix"
echo "Opened Mac Mouse Fix: enable it there and grant Accessibility access if asked."
