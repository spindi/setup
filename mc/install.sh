#!/bin/bash
# Install Midnight Commander and link this folder's config into place.
# The config is linked, not copied. Save-settings-on-exit is off in ini, so mc only
# writes to this file when you save deliberately (F9 > Options > Save setup).
set -euo pipefail
HERE="$(cd "$(dirname "$0")" && pwd)"
DEST="$HOME/.config/mc"

brew install mc

mkdir -p "$DEST"

# Keep an existing config that isn't already a link, rather than overwriting it.
if [ -f "$DEST/ini" ] && [ ! -L "$DEST/ini" ]; then
  mv "$DEST/ini" "$DEST/ini.backup"
  echo "Moved existing $DEST/ini to ini.backup"
fi

ln -sfn "$HERE/ini" "$DEST/ini"
echo "Linked $DEST/ini -> $HERE/ini"
