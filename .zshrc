# Created by newuser for 5.9

alias vi="nvim"

export EDITOR="nvim"
export HISTFILE="$HOME/.zsh_history"
export HISTSIZE=50000
export SAVEHIST=50000
setopt APPEND_HISTORY
setopt INC_APPEND_HISTORY
setopt SHARE_HISTORY

# Pure prompt
fpath+=($HOME/.config/zsh/pure)
autoload -U promptinit; promptinit
prompt pure

# Zsh completions
fpath+=($HOME/.config/zsh/zsh-completions/src)
autoload compinit && compinit

# fzf
source <(fzf --zsh)

# Open in tmux popup if on tmux, otherwise use --height mode
export FZF_DEFAULT_OPTS='--height 40% --tmux bottom,40% --layout reverse --border top'

# eza
alias ls="eza --icons=always"

# zoxide
eval "$(zoxide init zsh --cmd cd)"

# yazi
function y() {
	local tmp="$(mktemp -t "yazi-cwd.XXXXXX")" cwd
	yazi "$@" --cwd-file="$tmp"
	IFS= read -r -d '' cwd < "$tmp"
	[ -n "$cwd" ] && [ "$cwd" != "$PWD" ] && builtin cd -- "$cwd"
	rm -f -- "$tmp"
}


#bat
alias -g -- -h='-h 2>&1 | bat --language=help --style=plain'
alias -g -- --help='--help 2>&1 | bat --language=help --style=plain'

# Preview file content using bat (https://github.com/sharkdp/bat)
export FZF_CTRL_T_OPTS="
  --walker-skip .git,node_modules,target
  --preview 'bat -n --color=always {}'
  --bind 'ctrl-/:change-preview-window(down|hidden|)'"

# Print tree structure in the preview window
export FZF_ALT_C_OPTS="
  --walker-skip .git,node_modules,target
  --preview 'tree -C {}'"

export PATH="$HOME/.local/bin:$PATH"
export PATH="$HOME/.cargo/bin:$PATH"
export npm_config_prefix="$HOME/.local"

bindkey -s ^f "tmux-sessionizer\n"
bindkey -s '\eh' "tmux-sessionzer -s 0\n"
bindkey -s '\et' "tmux-sessionzer -s 1\n"
bindkey -s '\en' "tmux-sessionzer -s 2\n"
bindkey -s '\es' "tmux-sessionzer -s 3\n"

alias get_esprs=". $HOME/export-esp.sh"

[ -f "/home/gerkul/.ghcup/env" ] && . "/home/gerkul/.ghcup/env" # ghcup-env
