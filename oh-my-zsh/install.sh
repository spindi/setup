#!/bin/sh
# Installs Oh My Zsh, the third-party plugins .zshrc loads, and the tools it calls.
# Safe to re-run: anything already installed is skipped. Needs Homebrew first.
set -e

ZSH="${ZSH:-$HOME/.oh-my-zsh}"
ZSH_CUSTOM="${ZSH_CUSTOM:-$ZSH/custom}"

# Oh My Zsh. Keep the existing ~/.zshrc (the symlink to this repo) and don't start a new shell.
if [ ! -d "$ZSH" ]; then
  RUNZSH=no CHSH=no KEEP_ZSHRC=yes \
    sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)"
fi

# Plugins in .zshrc that don't ship with Oh My Zsh
clone_plugin() {
  [ -d "$ZSH_CUSTOM/plugins/$2" ] || git clone --depth 1 "https://github.com/$1.git" "$ZSH_CUSTOM/plugins/$2"
}
clone_plugin zsh-users/zsh-autosuggestions           zsh-autosuggestions
clone_plugin zsh-users/zsh-history-substring-search  zsh-history-substring-search
clone_plugin zdharma-continuum/fast-syntax-highlighting fast-syntax-highlighting

# Tools .zshrc uses: prompt, ls, colours, fuzzy finding and its preview, aliases
brew install starship eza vivid fzf fd bat ripgrep git-delta glab lazygit btop neovim

# Neovim's Mason installs some language servers with npm
brew install node

# Terminal font (Ghostty config)
brew install --cask font-fira-code-nerd-font
