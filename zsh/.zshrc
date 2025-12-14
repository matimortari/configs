# Path
export PATH="$HOME/.local/bin:$HOME/.bun/bin:$HOME/.npm-global/bin:$PATH"
export PATH="$HOME/.cargo/bin:$PATH"
export PATH="$PATH:/usr/local/go/bin:$HOME/go/bin"

# Oh My Zsh
export ZSH="$HOME/.oh-my-zsh"
ZSH_THEME=""
zstyle ':omz:update' mode auto
plugins=(git zsh-syntax-highlighting zsh-autosuggestions zsh-shift-select)
source "$ZSH/oh-my-zsh.sh"

# Tools
eval "$(atuin init zsh)"
eval "$(pay-respects zsh --alias)"
[[ -s "$HOME/.bun/_bun" ]] && source "$HOME/.bun/_bun"

# Prompt
eval "$(starship init zsh)"

# pay-respects
function __pr_base() {
	_PR_MODE="$1" _PR_PREFIX="" _PR_LAST_COMMAND="$2" _PR_ALIAS="`alias`" _PR_SHELL="zsh" "pay-respects"
}
