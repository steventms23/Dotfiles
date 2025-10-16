# ~/.bashrc — organized & idempotent
# Non-interactive shells: bail early
case $- in *i*) ;; *) return ;; esac

# ---------- Environment ----------
export LANG=${LANG:-en_US.UTF-8}
export LC_ALL=${LC_ALL:-en_US.UTF-8}
export EDITOR=${EDITOR:-vim}
export VISUAL=${VISUAL:-$EDITOR}
export PAGER=${PAGER:-less}
export LESS='-RFX'
export GPG_TTY="$(tty)"

# ---------- History (large, append-only, timestamped) ----------
export HISTCONTROL=ignoredups:ignorespace
export HISTSIZE=100000
export HISTFILESIZE=200000
export HISTTIMEFORMAT='%F %T '
shopt -s histappend
shopt -s cmdhist
PROMPT_COMMAND="history -a; $PROMPT_COMMAND"

# ---------- Shell behavior ----------
shopt -s checkwinsize
# shopt -s globstar   # enable if you want ** recursion
[ -x /usr/bin/lesspipe ] && eval "$(SHELL=/bin/sh lesspipe)"

# ---------- PATH helpers (dedupe-safe) ----------
path_contains() { case ":$PATH:" in *":$1:"*) return 0 ;; *) return 1 ;; esac; }
path_prepend() { path_contains "$1" || PATH="$1:${PATH#:}"; }
path_append()  { path_contains "$1" || PATH="$PATH:$1"; }

# kube krew
[ -d "${KREW_ROOT:-$HOME/.krew}/bin" ] && path_prepend "${KREW_ROOT:-$HOME/.krew}/bin"

# ---------- Prompt ----------
# Prefer oh-my-posh; otherwise fall back to a lean PS1
if command -v oh-my-posh >/dev/null 2>&1; then
  eval "$(oh-my-posh init bash --config ~/oh-my-posh/themes/clean-detailed.omp.json)"
else
  case "$TERM" in
    xterm*|rxvt*|tmux*|screen*) PS1_TITLE='\[\e]0;\u@\h: \w\a\]';;
    *) PS1_TITLE='';;
  esac
  PS1="${PS1_TITLE}\u@\h:\w$ "
fi

# ---------- Colors & Aliases ----------
if command -v dircolors >/dev/null 2>&1; then
  test -r ~/.dircolors && eval "$(dircolors -b ~/.dircolors)" || eval "$(dircolors -b)"
fi
alias ls='ls --color=auto'
alias ll='ls -alF'
alias la='ls -A'
alias l='ls -CF'

alias grep='grep --color=auto'
alias egrep='grep -E --color=auto'
alias fgrep='grep -F --color=auto'

# Desktop notify helper for long jobs
alias alert='notify-send --urgency=low -i "$([ $? = 0 ] && echo terminal || echo error)" \
  "$(history|tail -n1|sed -e '\''s/^\s*[0-9]\+\s*//;s/[;&|]\s*alert$//'\'')"'

# Extra aliases if present
[ -f ~/.bash_aliases ] && . ~/.bash_aliases

# ---------- Completion ----------
if ! shopt -oq posix; then
  if [ -f /usr/share/bash-completion/bash_completion ]; then
    . /usr/share/bash-completion/bash_completion
  elif [ -f /etc/bash_completion ]; then
    . /etc/bash_completion
  fi
fi

# ---------- SSH agent (reuse if possible; add key quietly) ----------
SSH_ENV="$HOME/.ssh/agent.env"
start_agent() {
  (umask 077; ssh-agent >"$SSH_ENV")
  . "$SSH_ENV" >/dev/null 2>&1
}
if [ -f "$SSH_ENV" ]; then
  . "$SSH_ENV" >/dev/null 2>&1
  ssh-add -l >/dev/null 2>&1 || start_agent
else
  start_agent
fi
if [ -r "$HOME/.ssh/id_ed25519" ]; then
  ssh-add -l 2>/dev/null | grep -q "id_ed25519" || ssh-add "$HOME/.ssh/id_ed25519" 2>/dev/null || true
fi

# ---------- Toolchains ----------
# fnm (Node)
if command -v fnm >/dev/null 2>&1; then
  eval "$(fnm env)"
fi

# SDKMAN — keep near the end (per SDKMAN docs)
export SDKMAN_DIR="$HOME/.sdkman"
[ -s "$HOME/.sdkman/bin/sdkman-init.sh" ] && . "$HOME/.sdkman/bin/sdkman-init.sh"

# ---------- Cosmetic / system info ----------
if command -v neofetch >/dev/null 2>&1; then
  [ -z "$SSH_TTY" ] && neofetch
fi

# ---------- Modular overrides ----------
[ -r "$HOME/.bashrc.local" ] && . "$HOME/.bashrc.local"
if [ -d "$HOME/.bashrc.d" ]; then
  for f in "$HOME/.bashrc.d"/*.sh; do
    [ -r "$f" ] && . "$f"
  done
fi

