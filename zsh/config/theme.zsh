# theme.zsh：Starship 提示符（未安装时安静跳过）

if command_exists starship; then
	if [[ -z "$STARSHIP_CONFIG" && -r "${ZSH_CONFIG_HOME:-$HOME/.config/zsh}/theme/starship.toml" ]]; then
		export STARSHIP_CONFIG="${ZSH_CONFIG_HOME:-$HOME/.config/zsh}/theme/starship.toml"
	fi
	eval "$(starship init zsh)"
fi
