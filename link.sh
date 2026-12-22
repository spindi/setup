#!/bin/bash
# Link this repo's configs into place. Safe to re-run, and re-run it after pulling a change that
# moves a file: each link is pointed at the file's current place in the repo.
# A real file already at a link's place is moved aside to <name>.backup first.
set -euo pipefail
SETUP="$(cd "$(dirname "$0")" && pwd)"

link() { # link <file in this repo> <where it goes>
  local src="$SETUP/$1" dest="$2"
  mkdir -p "$(dirname "$dest")"
  if [ -e "$dest" ] && [ ! -L "$dest" ]; then
    local backup="$dest.backup"
    local n=1
    while [ -e "$backup" ] || [ -L "$backup" ]; do
      backup="$dest.backup.$n"
      n=$((n + 1))
    done
    mv "$dest" "$backup"
    echo "Moved existing $dest to $backup"
  fi
  ln -sfn "$src" "$dest"
  echo "$dest -> $1"
}

# Shell
link config/zsh/.zshrc                ~/.zshrc
link config/starship/starship.toml    ~/.config/starship.toml

# Terminal, editor and tools
link config/ghostty/config            ~/.config/ghostty/config
link config/nvim                      ~/.config/nvim
link config/lazygit                   ~/.config/lazygit
link config/btop                      ~/.config/btop
link config/mc/ini                    ~/.config/mc/ini
link config/opencode/opencode.json    ~/.config/opencode/opencode.json

# Git: global ignore (git reads ~/.config/git/ignore by default)
link config/git/ignore                ~/.config/git/ignore

# Scripts on PATH
for f in "$SETUP"/bin/*; do
  link "bin/$(basename "$f")" ~/.local/bin/"$(basename "$f")"
done

# Git: include the shared settings from ~/.gitconfig, which stays local to each Mac and holds
# the name and email. Drop includes of this repo's gitconfig from before it last moved.
SHARED="$SETUP/config/git/gitconfig"
{ git config --global --get-all include.path 2>/dev/null || true; } | while read -r path; do
  if [ "$path" != "$SHARED" ] && [ "$(basename "$path")" = gitconfig ] && [ ! -e "$path" ]; then
    git config --global --fixed-value --unset include.path "$path"
    echo "Removed stale git include $path"
  fi
done
if ! git config --global --get-all include.path 2>/dev/null | grep -qxF "$SHARED"; then
  git config --global --add include.path "$SHARED"
fi
echo "~/.gitconfig includes config/git/gitconfig"
