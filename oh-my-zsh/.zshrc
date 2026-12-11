# Set name of the theme to load --- if set to "random", it will
# load a random theme each time Oh My Zsh is loaded, in which case,
# to know which specific one was loaded, run: echo $RANDOM_THEME
# See https://github.com/ohmyzsh/ohmyzsh/wiki/Themes
# ZSH_THEME="agnoster-spindi"
# ZSH_THEME="powerlevel10k" # set by `omz`

# Set list of themes to pick from when loading at random
# Setting this variable when ZSH_THEME=random will cause zsh to load
# a theme from this variable instead of looking in $ZSH/themes/
# If set to an empty array, this variable will have no effect.
# ZSH_THEME_RANDOM_CANDIDATES=( "robbyrussell" "agnoster" )

# Uncomment the following line to use case-sensitive completion.
# CASE_SENSITIVE="true"

# Uncomment the following line to use hyphen-insensitive completion.
# Case-sensitive completion must be off. _ and - will be interchangeable.
# HYPHEN_INSENSITIVE="true"

# Uncomment one of the following lines to change the auto-update behavior
# zstyle ':omz:update' mode disabled  # disable automatic updates
# zstyle ':omz:update' mode auto      # update automatically without asking
# zstyle ':omz:update' mode reminder  # just remind me to update when it's time

# Uncomment the following line to change how often to auto-update (in days).
# zstyle ':omz:update' frequency 13

# Uncomment the following line if pasting URLs and other text is messed up.
# DISABLE_MAGIC_FUNCTIONS="true"

# Uncomment the following line to disable colors in ls.
# DISABLE_LS_COLORS="true"

# Uncomment the following line to disable auto-setting terminal title.
# DISABLE_AUTO_TITLE="true"

# Uncomment the following line to enable command auto-correction.
# ENABLE_CORRECTION="true"

# Uncomment the following line to display red dots whilst waiting for completion.
# You can also set it to another string to have that shown instead of the default red dots.
# e.g. COMPLETION_WAITING_DOTS="%F{yellow}waiting...%f"
# Caution: this setting can cause issues with multiline prompts in zsh < 5.7.1 (see #5765)
# COMPLETION_WAITING_DOTS="true"

# Uncomment the following line if you want to disable marking untracked files
# under VCS as dirty. This makes repository status check for large repositories
# much, much faster.
# DISABLE_UNTRACKED_FILES_DIRTY="true"

# Uncomment the following line if you want to change the command execution time
# stamp shown in the history command output.
# You can set one of the optional three formats:
# "mm/dd/yyyy"|"dd.mm.yyyy"|"yyyy-mm-dd"
# or set a custom format using the strftime function format specifications,
# see 'man strftime' for details.
# HIST_STAMPS="mm/dd/yyyy"

# Would you like to use another custom folder than $ZSH/custom?
# ZSH_CUSTOM=/path/to/new-custom-folder

# Which plugins would you like to load?
# Standard plugins can be found in $ZSH/plugins/
# Custom plugins may be added to $ZSH_CUSTOM/plugins/
# Example format: plugins=(rails git textmate ruby lighthouse)
# Add wisely, as too many plugins slow down shell startup.
plugins=(brew fzf git python z zsh-autosuggestions fast-syntax-highlighting zsh-history-substring-search web-search dotenv)

# Completion paths go in before Oh My Zsh, so its single compinit picks them up:
# Homebrew's (the brew plugin only adds them after compinit has run) and Docker Desktop's.
# Setting HOMEBREW_PREFIX also saves the brew plugin a `brew --prefix` call on every start.
export HOMEBREW_PREFIX="${HOMEBREW_PREFIX:-/opt/homebrew}"
fpath=($HOMEBREW_PREFIX/share/zsh/site-functions $HOME/.docker/completions $fpath)

export ZSH="$HOME/.oh-my-zsh"
source $ZSH/oh-my-zsh.sh

# User configuration

# export MANPATH="/usr/local/man:$MANPATH"

# You may need to manually set your language environment
# export LANG=en_US.UTF-8

# Preferred editor for local and remote sessions
# if [[ -n $SSH_CONNECTION ]]; then
#   export EDITOR='vim'
# else
#   export EDITOR='nvim'
# fi

# Compilation flags
# export ARCHFLAGS="-arch $(uname -m)"

# Set personal aliases, overriding those provided by Oh My Zsh libs,
# plugins, and themes. Aliases can be placed here, though Oh My Zsh
# users are encouraged to define aliases within a top-level file in
# the $ZSH_CUSTOM folder, with .zsh extension. Examples:
# - $ZSH_CUSTOM/aliases.zsh
# - $ZSH_CUSTOM/macos.zsh
# For a full list of active aliases, run `alias`.
#
# Example aliases
# alias zshconfig="mate ~/.zshrc"
# alias ohmyzsh="mate ~/.oh-my-zsh"

export PATH=/opt/homebrew/bin:$HOME/go/bin:$HOME/.local/bin:$PATH
export XDG_CONFIG_HOME=$HOME/.config

alias h="history"

alias v="nvim --clean"
alias vi=nvim
alias vf='vi "$(fzf)"'

# using gnu ls for LS_COLORS compatible ls
alias ls="eza --no-user --time-style long-iso"
alias l="eza --no-user --time-style long-iso -l"
alias ll="eza --no-user --time-style long-iso -al"
alias lll="fd . | grep"
alias lz="lazygit"
alias lzd="lazydocker"
alias mysql="/opt/homebrew/opt/mysql-client@8.0/bin/mysql"
alias t="eza -T"
alias top="btop"
alias claude="DEBUG=0 claude"
alias plog='~/Documents/Repo/lattice/bin/log'
# LS_COLORS from vivid, cached; regenerated when vivid is upgraded
_ls_colors_cache="${XDG_CACHE_HOME:-$HOME/.cache}/vivid-ayu.ls_colors"
if [[ ! -s $_ls_colors_cache || $_ls_colors_cache -ot ${commands[vivid]:A} ]]; then
  mkdir -p "${_ls_colors_cache:h}" && vivid generate ayu >| "$_ls_colors_cache"
fi
export LS_COLORS="$(<$_ls_colors_cache)"
unset _ls_colors_cache

# editor
export VISUAL=vi
export EDITOR=$VISUAL

# key bindings
bindkey "$terminfo[kcuu1]" history-substring-search-up
bindkey "$terminfo[kcud1]" history-substring-search-down

# completion
## include hidden files in search
_comp_options+=(globdots)
## default preview
export FZF_DEFAULT_OPTS='--height=80% --preview="bat --color=always {}" --preview-window=top:40%:wrap'
## turn off the preview on CTRL-R
export FZF_CTRL_R_OPTS="--preview=''"
export FZF_DEFAULT_COMMAND='fd'

export HARAMBE_ROOT="$HOME/Documents/Repo/partnerize"

# Starship prompt
# Plain prompt inside mc's subshell: mc can't detect starship's prompt and stalls on start.
if [ -z "$MC_SID" ]; then
  eval "$(starship init zsh)"
fi

# virtual enable / disable
source ~/Documents/Repo/setup/oh-my-zsh/chpwd_virtual.sh

# partnerize specific
[[ -f ~/.partnerize ]] && source ~/.partnerize

# histroy control, no dups
export HISTSIZE=1000000
export SAVEHIST=1000000
setopt HIST_IGNORE_ALL_DUPS
setopt HIST_FIND_NO_DUPS
setopt HIST_REDUCE_BLANKS

# Added by LM Studio CLI (lms)
export PATH="$PATH:$HOME/.lmstudio/bin"
# End of LM Studio CLI section

# Claude code branch picker
cc() {
  local b; b=$(git branch --show-current 2>/dev/null)
  if [[ -n $b ]]; then command claude -n "$b" "$@"; else command claude "$@"; fi
}

# Trigger pwd for virtual envs
cd .

# Open files limit bump
ulimit -n 10240

# Added by Antigravity IDE
export PATH="$HOME/.antigravity-ide/antigravity-ide/bin:$PATH"
