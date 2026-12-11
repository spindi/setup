#!/bin/bash
# Keep karabiner.json in this folder and ~/.config/karabiner/karabiner.json in step.
#
#   ./sync.sh            copy the live config into this repo (after changing settings in Karabiner)
#   ./sync.sh --install  copy this repo's config into place (on a new Mac, or after pulling)
#
# Why a copy and not a link: Karabiner replaces karabiner.json when it saves, which breaks a
# file link. Linking the whole ~/.config/karabiner folder survives that, but Karabiner's root
# service can't read files under ~/Documents (macOS privacy protection), so remapping stops.
set -euo pipefail
HERE="$(cd "$(dirname "$0")" && pwd)"
REPO="$HERE/karabiner.json"
LIVE="$HOME/.config/karabiner/karabiner.json"

if [ "${1:-}" = "--install" ]; then
  mkdir -p "$(dirname "$LIVE")"
  if [ -f "$LIVE" ] && ! cmp -s "$REPO" "$LIVE"; then
    cp "$LIVE" "$LIVE.bak"
    echo "Backed up the current config to $LIVE.bak"
  fi
  cp "$REPO" "$LIVE"
  echo "Installed $REPO -> $LIVE (Karabiner reloads it automatically)"
else
  if cmp -s "$LIVE" "$REPO"; then
    echo "Already in sync."
  else
    cp "$LIVE" "$REPO"
    echo "Copied $LIVE -> $REPO"
    git -C "$HERE" diff --stat -- karabiner.json || true
  fi
fi
