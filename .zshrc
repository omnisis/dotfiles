# =================================================================================
# History
# =================================================================================
HISTFILE="$XDG_STATE_HOME/zsh/history"
HISTSIZE=100000
SAVEHIST=100000

setopt APPEND_HISTORY
setopt SHARE_HISTORY
setopt HIST_IGNORE_DUPS
setopt HIST_IGNORE_SPACE
setopt HIST_EXPIRE_DUPS_FIRST
setopt HIST_FIND_NO_DUPS


# =================================================================================
# Shell Behavior
# =================================================================================
setopt AUTOCD
setopt NOBEEP
setopt NUMERIC_GLOB_SORT # sort file10 after file9, not after file1

# =================================================================================
# Pager
# =================================================================================
if command -v bat >/dev/null 2>&1; then
				export MANPAGER="sh -c 'col -bx | bat -l man -p'"
elif command -v batcat >/dev/null 2>&1; then
				export MANPAGER="batcat -l man -p"
fi

# =================================================================================
# Navigation/Completion
# =================================================================================
# Initialize zoxide
eval "$(zoxide init zsh)"

# Load completion system
autoload -Uz compinit bashcompinit

# Initialize completion with cached metadata file
compinit -d "$XDG_CACHE_HOME/zsh/zcompdump"
bashcompinit

# Enable interactive completion menu selection
zstyle ':completion:*' menu select

# Make completion case-insensitive
zstyle ':completion:*' matcher-list 'm:{a-z}={A-Za-z}'

# Fuzzy finder
FZF_ROOT=/opt/homebrew/opt/fzf/shell # MacOS: Apple Silicon
#FZF_ROOT=/usr/local/opt/fzf/shell # MacOS: Homebrew (Intel)
#FZF_ROOT=/usr/share/doc/fzf/examples # Ubuntu

source $FZF_ROOT/key-bindings.zsh
source $FZF_ROOT/completion.zsh


# =================================================================================
# Modular Config
# =================================================================================
source "$ZDOTDIR/fzf.zsh"
source "$ZDOTDIR/aliases.zsh"
source "$ZDOTDIR/bindings.zsh"
source "$ZDOTDIR/prompt.zsh"
source "$ZDOTDIR/git-url.zsh"

# LOAD LAST -- Activates any 3P or custom plugins we might have
source "$ZDOTDIR/plugins.zsh" 

# Mise is an asdf replacement that manages multiple installed versions of common developer tools
eval "$(mise activate zsh)"

# Bob is an nvim version manager written in Rust
eval "$(bob complete zsh)"

# Chezmoi is modern alternative to GNU Stow for managing system configs
eval "$(chezmoi completion zsh)"
