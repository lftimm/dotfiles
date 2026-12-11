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

PROMPT=' %F{#11736D}%~ %F{#1793d1}❯%f '
RPROMPT='${vcs_info_msg_0_}'

export PATH="/home/tilt/.pixi/bin:$PATH"
export PATH=$PATH:/usr/lib64/openmpi/bin

nvim() {
  local owner
  owner=$(stat -c %U $1 2>/dev/null)
  if [ $owner = "root" ]; then
    sudoedit "$1"
  else
    command nvim "$1"
  fi
}

alias vim="nvim"
alias v="nvim ."

alias p="cd ~/p"
alias tcc="cd ~/p/tcc"
alias cpp="cd ~/p/cpp"

alias pcad="ssh -i ~/.ssh/id_ed25519 lftimm@pcad.inf.ufrgs.br"

alias lnix="cd /etc/nixos/"
alias nix-env=""
