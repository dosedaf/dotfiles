# Enable Powerlevel10k instant prompt. Should stay close to the top of ~/.zshrc.
# Initialization code that may require console input (password prompts, [y/n]
# confirmations, etc.) must go above this block; everything else may go below.
if [[ -r "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
  source "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
fi

source /usr/share/cachyos-zsh-config/cachyos-config.zsh

# To customize prompt, run `p10k configure` or edit ~/.p10k.zsh.
[[ ! -f ~/.p10k.zsh ]] || source ~/.p10k.zsh

bindkey -v
eval "$(zoxide init zsh)"
source <(fzf --zsh)

alias ls='eza'
alias ll='eza -lah --icons'
alias la='eza -a --icons'
alias cat='bat'

function y() {
    local tmp="$(mktemp -t "yazi-cwd.XXXXXX")"

    yazi "$@" --cwd-file="$tmp"

    if [[ -r "$tmp" ]]; then
        local cwd="$(cat -- "$tmp")"
        if [[ -n "$cwd" && "$cwd" != "$PWD" && -d "$cwd" ]]; then
            builtin cd -- "$cwd"
        fi
    fi

    rm -f -- "$tmp"
}

autoload -Uz compinit && compinit

alias ..='cd ..'
alias ...='cd ../..'
alias ....='cd ../../..'
alias .....='cd ../../../..'

alias -g root="$HOME"

# Ctrl-r       → find an old command
# Alt-c        → fuzzy-find a directory
# z project    → jump to a known project
# y            → browse filesystem visually
# rg foo       → find code/text
# fd lua       → find files
# eza          → list files
# nvim .       → edit
# tmux         → persistent workspace
