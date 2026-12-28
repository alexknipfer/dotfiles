source_if_exists () {
    if test -r "$1"; then
        source "$1"
    fi
}

source_if_exists $HOME/.env.sh
source_if_exists $DOTFILES/zsh/aliases.zsh
export PATH="$PATH:$HOME/.local/bin"

# Path to your oh-my-zsh installation.
export ZSH="$HOME/.oh-my-zsh"

# Set the theme for your Zsh prompt
ZSH_THEME="spaceship"
SPACESHIP_PACKAGE_SHOW=false
SPACESHIP_DOCKER_SHOW=false

# Configure plugins for Zsh
plugins=(
  git
  zsh-autosuggestions
)

# Disable zsh compfix (may improve performance)
ZSH_DISABLE_COMPFIX=true

# Initialize oh-my-zsh
source $ZSH/oh-my-zsh.sh

# precmd() {
#   source $DOTFILES/zsh/aliases.zsh
# }

# Initialize Homebrew for use in the shell
if [[ -x /opt/homebrew/bin/brew ]]; then
  eval "$(/opt/homebrew/bin/brew shellenv)"
fi

# Activate mise for Zsh
if (( $+commands[mise] )); then
  eval "$(mise activate zsh)"
fi

bindkey -s '^f' 'tmux-sessionizer\n'

# pnpm
if [[ "$OSTYPE" == darwin* ]]; then
  export PNPM_HOME="$HOME/Library/pnpm"
else
  export PNPM_HOME="$HOME/.local/share/pnpm"
fi
case ":$PATH:" in
  ":$PNPM_HOME/bin:"*) ;;
  *) export PATH="$PNPM_HOME/bin:$PATH" ;;
esac
# pnpm end
