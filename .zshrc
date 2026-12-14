export ZSH="$HOME/.oh-my-zsh"
export EDITOR="nvim"
ZSH_DISABLE_COMPFIX=true
ZSH_THEME="robbyrussell"

plugins=(git)

autoload -Uz compinit && compinit
autoload -Uz vcs_info

precmd_vcs_info() { vcs_info }
precmd_functions+=( precmd_vcs_info )
setopt prompt_subst
zstyle ':vcs_info:git:*' formats '%b'

#PROMPT=' %F{#11736D}%~ %F{#1793d1}❯%f '
RPROMPT='${vcs_info_msg_0_}'
PROMPT="%B%F{15}%n%f%b%F{33}@%f%F{33}%m%f %F{39}%~%f%F{69} ❯%f "

export PATH="/home/tilt/.pixi/bin:$PATH"
export PATH=$PATH:/usr/lib64/openmpi/bin

for f in "$HOME/p/dotfiles/scripts"/*.sh; do
  [ -f "$f" ] && source "$f"
done

alias vim="nvim"
alias v="nvim ."

alias p="cd ~/p"
alias tcc="cd ~/p/tcc"
alias cpp="cd ~/p/cpp"

alias pcad="ssh -i ~/.ssh/id_ed25519 lftimm@pcad.inf.ufrgs.br"

alias lnix="cd /etc/nixos/"
alias nix-env=""
