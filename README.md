# Setup

Dotfiles and other bits I move between machines, so they behave the same everywhere.
Currently that's two Apple silicon Macs, kept in sync by pulling this repo.

## In use

| Tool | Folder | How it's put in place |
|---|---|---|
| zsh ([Oh My Zsh](https://ohmyz.sh) + [starship](https://starship.rs)) | `oh-my-zsh/`, `starship/` | Symlinks |
| [Ghostty](https://ghostty.org) | `ghostty/` | Symlink |
| Neovim ([LazyVim](https://www.lazyvim.org)) | `nvim/` | Symlink |
| [lazygit](https://github.com/jesseduffield/lazygit) | `lazygit/` | Symlink |
| [btop](https://github.com/aristocratos/btop) | `btop/` | Symlink |
| [opencode](https://opencode.ai) | `opencode/` | Symlink |
| git | `git/` | Included from `~/.gitconfig` by `git/install.sh` |
| [Karabiner-Elements](https://karabiner-elements.pqrs.org) | `karabiner/` | Copied (see [its README](karabiner/readme.md)) |

### Symlinks

```sh
SETUP=~/Documents/Repo/setup
mkdir -p ~/.config/ghostty ~/.config/opencode
ln -s $SETUP/oh-my-zsh/.zshrc             ~/.zshrc
ln -s $SETUP/starship/starship.toml       ~/.config/starship.toml
ln -s $SETUP/ghostty/config               ~/.config/ghostty/config
ln -s $SETUP/nvim                         ~/.config/nvim
ln -s $SETUP/lazygit                      ~/.config/lazygit
ln -s $SETUP/btop                         ~/.config/btop
ln -s $SETUP/opencode/opencode.json       ~/.config/opencode/opencode.json
```

btop rewrites `btop.conf` when it exits, so expect small diffs there after a btop upgrade.

### git

```sh
git/install.sh
git config --global user.name  "…"
git config --global user.email "…"
```

`git/gitconfig` holds the shared settings (delta as the pager, zdiff3 conflicts, auto-setup of remote
branches, prune on fetch, autostash on rebase). Name and email stay in `~/.gitconfig` on each machine,
not in this repo.

### Karabiner

`karabiner.json` is copied, not linked, because Karabiner rewrites it. Copy it back here after changing
settings in Karabiner's UI.

## New machine

1. Install [Homebrew](https://brew.sh), then Oh My Zsh and the zsh plugins with `oh-my-zsh/install.sh`.
2. Install the command-line tools the shell config expects:
   `brew install starship eza vivid fzf fd bat git-delta glab lazygit btop neovim`
3. Create the symlinks above, run `git/install.sh`, and copy `karabiner/karabiner.json`.

Machine-specific shell settings go in `~/.partnerize`, which `.zshrc` loads if it exists and which is not
in this repo.

## Everything else

The other folders are configs for tools and systems I've used before (Linux desktops, other terminals and
editors, Windows tweaks). They're kept for reference and aren't set up on the current machines.
