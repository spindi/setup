# Everything Homebrew installs for this setup. On a new Mac: brew bundle --file=Brewfile

# Shell: prompt, ls, colours, fuzzy finding and its preview (used by config/zsh/.zshrc)
brew "starship"
brew "eza"
brew "vivid"
brew "fzf"
brew "fd"
brew "bat"
brew "ripgrep"

# Terminal and editor
cask "ghostty"
cask "font-fira-code-nerd-font"   # the font in config/ghostty/config
brew "neovim"
brew "node"                       # Neovim's Mason installs some language servers with npm

# Git
brew "git-delta"                  # pager, set in config/git/gitconfig
brew "glab"
brew "lazygit"

# Command-line tools
tap "atlassian/homebrew-acli" # Jira helper `bn` in bin/; authenticate with `acli` after install
brew "acli"
brew "jq"                         # parses ACLI's JSON output in `bn`
brew "btop"
brew "midnight-commander"
brew "yq"
brew "visidata"
brew "poppler"                    # PDF tools: pdftotext, pdftoppm, pdfinfo
brew "pipx"                       # then: pipx install doq
brew "opencode"
cask "opencode-desktop"           # updates itself
cask "claude-code"
npm "torlnk"                      # torrent finder and downloader TUI; needs node (above)

# macOS
cask "karabiner-elements"         # config in macos/karabiner
cask "mac-mouse-fix"              # config in macos/mac_mouse_fix
tap "dimentium/autoraise"
cask "dimentium/autoraise/autoraiseapp"

# Apps
cask "dbeaver-community"
cask "deltachat"
cask "vivaldi"
# WeBalloon (websites as desktop apps) has no Homebrew cask: download the .dmg from
# https://weballoon.app/download or https://github.com/weballoon/weballoon/releases

# Removed, and not to be reinstalled:
# - rtk: shortened command output for AI coding tools. Little saving, and its filtered output
#   garbled what the tools saw. Uninstalled 2026-12-13: brew uninstall rtk
# - snip (cask from edouard-claude/tap): did the same job as rtk. Uninstalled and untapped
#   2026-12-13: brew uninstall --cask snip && brew untap edouard-claude/tap
