# If you come from bash you might have to change your $PATH.
# export PATH=$HOME/bin:$HOME/.local/bin:/usr/local/bin:$PATH

# Path to your Oh My Zsh installation.
export ZSH="$HOME/.oh-my-zsh"

# Plugins configuration
plugins=(git)

source $ZSH/oh-my-zsh.sh
source <(fzf --zsh)

# User configuration

# export MANPATH="/usr/local/man:$MANPATH"


export EDITOR='nvim'
export TMPDIR=$PREFIX/tmp
export TMP=$PREFIX/tmp
export TEMP=$PREFIX/tmp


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
#

eval "$(starship init zsh)"
eval "$(zoxide init zsh)"

# Override cd command to list directory contents automatically
cd() {
  z "$@" && ls -a
}


# Automatically start zellij if not already inside a zellij session
if [[ -z "$ZELLIJ" ]] && [[ -n "$PS1" ]]; then
  if zellij list-sessions 2>/dev/null | grep -q "default"; then
    exec zellij attach default
  else
    exec zellij attach -c default
  fi
fi

fastfetch
