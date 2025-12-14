# Path
export PATH="$HOME/.local/bin:$HOME/.bun/bin:$HOME/.npm-global/bin:$PATH"
export PATH="$HOME/.cargo/bin:$PATH"
export PATH="$PATH:/usr/local/go/bin:$HOME/go/bin"
export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && . "$NVM_DIR/nvm.sh"

# Oh My Zsh
export ZSH="$HOME/.oh-my-zsh"
ZSH_THEME=""
zstyle ':omz:update' mode auto
plugins=(git zsh-autosuggestions zsh-shift-select zsh-syntax-highlighting)
source "$ZSH/oh-my-zsh.sh"

# Tools
eval "$(atuin init zsh)"
eval "$(pay-respects zsh --alias)"
[[ -s "$HOME/.bun/_bun" ]] && source "$HOME/.bun/_bun"

# Prompt
eval "$(starship init zsh)"

