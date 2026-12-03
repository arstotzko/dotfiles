load_module() {
  if [ -n "$ABORTED" ]; then
    return
  fi

  module="$1"
  if [ -f "$module" ]; then
    source $module

    if [ "$?" != "0" ]; then
      echo "Failed to load zsh module $module"
      export ABORTED=1
      return
    fi
  fi
}

function colormap() {
  for i in {0..255}; do print -Pn "%K{$i}  %k%F{$i}${(l:3::0:)i}%f " ${${(M)$((i%6)):#3}:+$'\n'}; done
}

# alias
## shortcut
alias c='clear'
alias h='history'
alias k="kubectl"
alias h="helm"
alias tf="terraform"
alias a="ansible"
alias ap="ansible-playbook"

## listing
alias ll='ls -ltrh'
alias la='ls -rthA'
alias l='ls -rthal'

## visual studio code
alias code="open -a 'Visual Studio Code'"

## general propouse
alias grep='grep --color=auto'

if [ -f /usr/bin/batcat ]; then
  alias cat='batcat --style=plain --paging=never'
elif [ -f /usr/bin/bat ]; then
  alias cat='bat --style=plain --paging=never'
fi

if [ -f /usr/bin/exa ]; then
  alias ls='exa --group-directories-first'
  alias tree='exa -T'
else
  alias ls="ls --color=auto"
fi

## wsl aliases
if [ -f "/proc/sys/fs/binfmt_misc/WSLInterop" ]; then
  alias ssh="ssh.exe"
fi

# keybinds
## general
bindkey -e
bindkey "\e[3~" delete-char
bindkey '\e[1~' beginning-of-line
bindkey '\e[4~' end-of-line

## search
bindkey '^[[A' history-beginning-search-backward
bindkey '^[[B' history-beginning-search-forward
bindkey '^[OA' history-beginning-search-backward
bindkey '^[OB' history-beginning-search-forward

## vanilla behavior is to move by characters
bindkey -M viins '^b' backward-word
bindkey -M viins '^f' forward-word

## ctrl and delete
bindkey '^H' backward-kill-word
bindkey '5~' kill-word

## crtl and Arrows
bindkey "^[[1;5C" forward-word
bindkey "^[[1;5D" backward-word

## conveniences
bindkey -M viins '^a' beginning-of-line
bindkey -M viins '^d' push-line-or-edit

ZSH_THEME="agnoster"

export ZSH="$HOME/.oh-my-zsh"

export PATH="$HOME/bin:$PATH"

plugins=(git)

eval "$(starship init zsh)"
