echo "\nLoading user .zshrc at $(date +"%Z %Y-%m-%d %H:%M:%S")"
# Only source this once.
# if [ -n "${__ZSHRC_SOURCED}" ]; then return; fi
# export __ZSHRC_SOURCED=1
# echo "\nLoading user .zshrc at $(date +"%Z %Y-%m-%d %H:%M:%S")"

# Source system wide profile
# Source global definitions
# if [ -f /etc/profile ]; then
# 	. /etc/profile
# fi

# 2024-06-09 christoph@leygraf.2024-06-09
# This has been used in the past to have a common setup across multiple shells.
#if [ -f ~/.clenv ]; then
# source ~/.clenv > /dev/null 2>&1
#fi

#
# (moved from .clenv)
#
alias sp="source ~/.zshrc"
alias ss="sudo su -"
alias bs="brew search"
# tmux & zellij ...
alias tmi='tmux has-session -t "cleygraf@$HOST" || tmux new-session -d -s "cleygraf@$HOST" && tmux -u -CC attach -t "cleygraf@$HOST"'
alias tm='tmux has-session -t "cleygraf@$HOST" || tmux new-session -d -s "cleygraf@$HOST" && tmux -u attach -t "cleygraf@$HOST"'
alias zellij="zellij attach --create \"$USER$(if [ "XX$HOST" != "XX" ]; then echo "@$HOST"; elif [ "xx$HOSTNAME" != "XX" ]; then echo "@$HOSTNAME"; fi)\""
# ssh
alias sshu="ssh -o UserKnownHostsFile=/dev/null -o StrictHostKeyChecking=no"
alias shgw="ssh -l cleygraf home-gw.leyux.org"
alias spgw="ssh -l cleygraf praxis-gw.leyux.org"
alias snwn="ssh -l cleygraf nixos-wn.leyux.org"
alias sdoc="ssh cleygraf@docker.wn.leyux.de"
alias soct="ssh cleygraf@octopi.wn.leyux.org"
alias sgw="ssh -l cleygraf gw.wn.leyux.de"
alias sk3s="ssh cleygraf@k3s.wn.leyux.de"
alias sub="ssh cleygraf@ubuntu22"
alias vssh='vagrant ssh'
# k8s
alias k='kubectl'
alias kx='f() { [ "$1" ] && kubectl config use-context $1 || kubectl config current-context ; } ; f'
alias kn='f() { [ "$1" ] && kubectl config set-context --current --namespace $1 || kubectl config view --minify | grep namespace | cut -d" " -f6 ; } ; f'
alias kgc="kubectl config get-contexts"
alias kuc="kubectl config use-context"
# git
alias gs="git status"
alias gc="git commit"
alias gd="git diff "
# Markdown
alias mdl="docker run --rm --init -v $PWD:/code/ registry.gitlab.com/pipeline-components/markdownlint:latest - --style all -i -r ~MD004,~MD009,~MD013,~MD025,~MD032,~MD041 --warnings"
alias marp='docker run --rm --init -v $PWD:/home/marp/app/ -e LANG=$LANG -e MARP_USER="$(id -u):$(id -g)" marpteam/marp-cli'

#
# colorls support
# https://github.com/athityakumar/colorls
alias ls="ls -G"
alias lc='colorls -A --sd'
alias llc='colorls -lA --sd'

# If available use eza instead of default 'ls'
if command -v eza &> /dev/null
then
       alias ls="eza --icons=always"
       alias ll="eza --git -l -a --icons=always"
       alias lt="eza --git -l -a --tree --icons=always"
else
       #alias ll="ls -al --color=auto"
       alias ll="ls -alG"
fi

# Use peco to easily search history
# Inspired by https://github.com/craftzdog/dotfiles-public/blob/master/.config/fish/functions/peco_select_history.fish
psh () {
  if [ "$#" -eq "0" ]; then
    peco_flags="--layout=bottom-up"
  else
    peco_flags="--layout=bottom-up --query $argv"
  fi

  history -r 1 | sed 's/^ *[0-9]* *//g'| uniq | peco $peco_flags | read bar

  if [ $bar ]; then
    print -z "$bar"
  fi
}

# Simple default prompt (might be overwriten later)
export PROMPT=$'\n'"%F{2}%B[%n@%m %1~]%(#.#.$) %b%F{0}"
 
# Enable colors
autoload -U colors && colors

### Added by christoph@leygraf.de 2020-09-12 ###
# from https://stackoverflow.com/questions/842338/how-do-i-tell-zsh-to-write-the-current-shells-history-to-my-history-file
HISTSIZE=10000
SAVEHIST=10000
if (( ! EUID )); then
	HISTFILE=~/.zsh_history_root
else
	HISTFILE=~/.zsh_history
fi
setopt INC_APPEND_HISTORY

# Basic auto/tab complete:
autoload -U compinit
zstyle ':completion:*' menu select
zmodload zsh/complist
compinit -u
_comp_options+=(globdots)       # Include hidden files.
unsetopt completealiases

# ZSH completion
command -v op &> /dev/null && eval "$(op completion zsh)" && compdef _op op && echo "op completion"
command -v kubectl &> /dev/null && eval "$(kubectl completion zsh)" && echo "kubectl completion"
command -v helm &> /dev/null && source <(helm completion zsh) && echo "helm completion"
command -v jf &> /dev/null && source <(jf completion zsh) && echo "jf completion"
command -v gh &> /dev/null && eval "$(gh completion -s zsh)" && compdef _gh gh && echo "gh completion"
command -v npm &> /dev/null && source <(npm completion) && echo "npm completion"
command -v atuin &> /dev/null && eval "$(atuin init zsh)"

#
# Git details in prompz
# https://salferrarello.com/zsh-git-status-prompt/
#
# Autoload zsh add-zsh-hook and vcs_info functions (-U autoload w/o substition, -z use zsh style)
autoload -Uz add-zsh-hook vcs_info
# Enable substitution in the prompt.
setopt prompt_subst
# Run vcs_info just before a prompt is displayed (precmd)
add-zsh-hook precmd vcs_info
# add ${vcs_info_msg_0} to the prompt
# e.g. here we add the Git information in red
PROMPT='%F{blue}${DISTRO_ICON} [%n@%m] %F{red}${vcs_info_msg_0_}%f %1~ %(#.#.$) '
if [ -f ~/bin/kube-ps1.sh ]; then
    source ~/bin/kube-ps1.sh
    NEWLINE=$'\n'
    PROMPT='${NEWLINE}%F{208}%B%(?.> .)%b%F{red}%(?..! )%F{208}%B%n@%m%b%f %F{green}${vcs_info_msg_0_}%f $(kube_ps1)%F{blue}%B>%b%f${NEWLINE}[%B%1~%b] '

    # Disable kubernetes details in prompt by default.
    kubeoff
    alias kon="kubeon"
    alias koff="kubeoff"
fi
# Enable checking for (un)staged changes, enabling use of %u and %c
zstyle ':vcs_info:*' check-for-changes true
# Set custom strings for an unstaged vcs repo changes (*) and staged changes (+)
zstyle ':vcs_info:*' unstagedstr '!'
zstyle ':vcs_info:*' stagedstr '+'
# Set the format of the Git information for vcs_info
zstyle ':vcs_info:git:*' formats       '%B> git: %b%u%c%m'
zstyle ':vcs_info:git:*' actionformats '%B> git: {%b|%a%u%c%m'
zstyle ':vcs_info:git*+set-message:*' hooks git-untracked

+vi-git-untracked() {
  if [[ $(git rev-parse --is-inside-work-tree 2> /dev/null) == 'true' ]] && \
     git status --porcelain | grep -m 1 '^??' &>/dev/null
  then
    hook_com[misc]='?'
  fi
}

test -e "${HOME}/.iterm2_shell_integration.zsh" && source "${HOME}/.iterm2_shell_integration.zsh"

# pyenv & pyenv-virtualenv
# from https://github.com/pyenv/pyenv?ref=timescale.com#set-up-your-shell-environment-for-pyenv
# from https://www.timescale.com/blog/jupyter-notebook-tutorial-setup-python-and-jupyter-notebooks-macos/
#
if which pyenv &> /dev/null; then
  export PYENV_ROOT="$HOME/.pyenv"
  [[ -d $PYENV_ROOT/bin ]] && export PATH="$PYENV_ROOT/bin:$PATH"
  eval "$(pyenv init -)"
fi
if which pyenv-virtualenv-init &> /dev/null; then eval "$(pyenv virtualenv-init -)"; fi


true
