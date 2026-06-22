# ====================================================================== 
# Modern CLI replacements
# ====================================================================== 
alias ls='eza --icons'
alias ll='eza -lh --icons --git'
alias la='eza -lah --icons --git'
alias tree='eza -lh --tree --icons --git'

compdef eza=ls

# Better cat
if command -v bat >/dev/null 2>&1; then
				alias cat='bat'
elif command -v batcat >/dev/null 2>&1; then
				alias bat='batcat'
				alias cat='batcat'
fi

# fd (fdfind on Ubuntu)
if command -v fdfind >/dev/null 2>&1; then
				alias fd='fdfind'
fi

# ====================================================================== 
# Core Utilities
# ====================================================================== 
alias grep='rg --color=auto'
alias diff='diff --color=auto'
alias df='df -h'

# ====================================================================== 
# Navigation
# ====================================================================== 
alias -- -='cd -'

alias fe='vim $(fzf --preview="bat --color=always {}")'

# ====================================================================== 
# Editor
# ====================================================================== 
alias vim='nvim'

# ====================================================================== 
# Git
# ====================================================================== 
alias glog='PAGER="less -F -X" git log'
alias gadog='PAGER="less -F -X" git log --all --decorate --oneline --graph'


# ====================================================================== 
# AI Tools
# ====================================================================== 
alias oc='opencode'


