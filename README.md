# Setup

Dotfiles and other bits I move between machines, so they behave the same everywhere.
Currently that's two Apple silicon Macs, kept in sync by pulling this repo.

## Layout

```
Brewfile     everything Homebrew installs
link.sh      links the configs below into place (safe to re-run)
config/      configs that are linked into ~ and ~/.config
bin/         scripts linked into ~/.local/bin
macos/       Mac settings that are copied or applied rather than linked
archive/     configs for tools and systems I no longer use, kept for reference
```

### config/ — linked by `link.sh`

| Tool | Folder | Linked to |
|---|---|---|
| zsh ([Oh My Zsh](https://ohmyz.sh)) | `zsh/` | `~/.zshrc` |
| [starship](https://starship.rs) prompt | `starship/` | `~/.config/starship.toml` |
| [Ghostty](https://ghostty.org) | `ghostty/` | `~/.config/ghostty/config` |
| Neovim ([LazyVim](https://www.lazyvim.org)) | `nvim/` | `~/.config/nvim` |
| [lazygit](https://github.com/jesseduffield/lazygit) | `lazygit/` | `~/.config/lazygit` |
| [btop](https://github.com/aristocratos/btop) | `btop/` | `~/.config/btop` |
| [Midnight Commander](https://midnight-commander.org) | `mc/` | `~/.config/mc/ini` |
| [opencode](https://opencode.ai) | `opencode/` | `~/.config/opencode/opencode.json` |
| git | `git/` | `~/.config/git/ignore`, and `gitconfig` is included from `~/.gitconfig` |

`git/gitconfig` holds the shared git settings (delta as the pager, zdiff3 conflicts, auto-setup of remote
branches, prune on fetch, autostash on rebase). Name and email stay in `~/.gitconfig` on each machine.

btop rewrites `btop.conf` when it exits, so expect small diffs there after a btop upgrade. mc only writes
`ini` when you save its setup deliberately (F9 › Options › Save setup).

### bin/ — linked into `~/.local/bin`

| Command | Does |
|---|---|
| `bn` | Prints a branch name for a Jira work item, e.g. `bn AUTO-123` (uses `acli` and `jq`, installed by the Brewfile) |
| `gb10` | Lists the 10 newest branches on `origin` |
| `basic-decode` | Decodes an HTTP Basic auth header or value |

### macos/ — copied or run by hand

| What | How |
|---|---|
| [Karabiner-Elements](https://karabiner-elements.pqrs.org) keyboard remapping | `karabiner/sync.sh --install`, see [its README](macos/karabiner/readme.md) |
| [Mac Mouse Fix](https://macmousefix.com) mouse settings | `mac_mouse_fix/install.sh`, see [its README](macos/mac_mouse_fix/README.md) |
| Fewer window animations | `remove_animations.sh` |
| Faster key repeat (14/1, past the slider limits) | `key_repeat.sh` |

Karabiner and Mac Mouse Fix rewrite their config files, so these are copies, not links. Copy them back
here after changing settings in the apps.

## New machine

1. Install [Homebrew](https://brew.sh), clone this repo to `~/Documents/Repo/setup`, then:

   ```sh
   brew bundle --file=Brewfile
   pipx install doq
   config/zsh/install.sh       # Oh My Zsh and its plugins
   ./link.sh
   git config --global user.name  "…"
   git config --global user.email "…"
   macos/karabiner/sync.sh --install
   macos/mac_mouse_fix/install.sh
   ```

2. Machine-specific shell settings go in `~/.partnerize`, which `.zshrc` loads if it exists and which is
   not in this repo. Put Partnerize and lattice-specific paths there, for example:

   ```sh
   export HARAMBE_ROOT="$HOME/Documents/Repo/partnerize"
   alias plog="$HOME/Documents/Repo/lattice/bin/log"
   ```

## After pulling

Run `./link.sh` again if a pull moved or added a linked file. It re-points every link at the file's
current place. If `macos/karabiner/karabiner.json` changed, run `macos/karabiner/sync.sh --install`.

## archive/

Kept for reference and not set up on the current machines.

| Folder | What's in it |
|---|---|
| `linux/` | i3 desktop, X11, rofi, qutebrowser, fonts and other Linux desktop bits |
| `windows/` | AutoHotkey, ZoomIt, WSL clipboard and registry tweaks |
| `macos/` | Hammerspoon |
| `shells/` | fish, bash, the old zsh config and prompt themes |
| `terminals/` | Alacritty, kitty, Terminal.app, tmux, screen |
| `editors/` | Vim, the Neovim config from before LazyVim, Spacemacs, VSpaceCode |
| `dev/` | Tool configs and installers: BigQuery, Kubernetes, Terraform, dbt, tig and more |
| `install/` | One-off install scripts from before the Brewfile |
| `misc/` | Old helper scripts, espanso, images and notes |
