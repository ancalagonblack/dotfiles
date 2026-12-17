# --- Cross-distro compatibility (Ubuntu uses batcat/fdfind) ---
if ! command -v bat &>/dev/null && command -v batcat &>/dev/null; then
    alias bat='batcat'
fi
if ! command -v fd &>/dev/null && command -v fdfind &>/dev/null; then
    alias fd='fdfind'
fi

# --- Modern ls (eza with clean fallback) ---
if command -v eza &>/dev/null; then
    alias ls='eza --icons --group-directories-first'
    alias ll='eza -lh --icons --group-directories-first --git'
    alias la='eza -lah --icons --group-directories-first --git'
    alias lt='eza --tree --level=2 --icons --group-directories-first'
else
    alias ls='ls --color=auto'
    alias ll='ls -lh'
    alias la='ls -lah'
fi

# --- Navigation & Safety ---
alias ..='cd ..'
alias ...='cd ../..'
alias ....='cd ../../..'
alias cp='cp -i'
alias mv='mv -i'
alias mkdir='mkdir -p'

# --- Editor & Dotfiles ---
if command -v nvim &>/dev/null; then
    alias v='nvim'
    alias vim='nvim'
    alias vi='nvim'
fi
alias dots='cd ~/.dotfiles'
alias reload='source ~/.zshrc'

# --- Git ---
alias gs='git status -sb'
alias ga='git add'
alias gc='git commit'
alias gp='git push'
alias gd='git diff'
alias gl='git log --oneline --graph --decorate -n 15'
