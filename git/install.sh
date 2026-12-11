#!/bin/sh
# Include the shared settings in this folder from ~/.gitconfig.
# ~/.gitconfig itself stays local to each Mac and holds the identity, e.g.:
#   git config --global user.name  "Your Name"
#   git config --global user.email "you@example.com"
SHARED="$(cd "$(dirname "$0")" && pwd)/gitconfig"

if git config --global --get-all include.path | grep -qxF "$SHARED"; then
  echo "Already included: $SHARED"
else
  git config --global --add include.path "$SHARED"
  echo "Added include for $SHARED to ~/.gitconfig"
fi

# Global ignore: git reads ~/.config/git/ignore by default, so link it to this folder's copy.
IGNORE="$(cd "$(dirname "$0")" && pwd)/ignore"
mkdir -p "$HOME/.config/git"
ln -sfn "$IGNORE" "$HOME/.config/git/ignore"
echo "Linked ~/.config/git/ignore -> $IGNORE"
