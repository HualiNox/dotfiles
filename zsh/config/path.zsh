# path.zsh：跨平台 PATH 管理
# 依赖 utils.zsh 中的 path_prepend_if_exists / command_exists

# 自动对全局 PATH / path 去重（保留首次出现顺序；需 -g 因在 _zsh_load 函数内加载）
typeset -gU path PATH

# macOS Homebrew：优先 Apple Silicon 路径，再回退 Intel
if [[ "$ZSH_PLATFORM" == "macos" ]]; then
    if [[ -x /opt/homebrew/bin/brew ]]; then
        eval "$(/opt/homebrew/bin/brew shellenv)"
    elif [[ -x /usr/local/bin/brew ]]; then
        eval "$(/usr/local/bin/brew shellenv)"
    fi

    # 按存在性挂载常用 Homebrew keg-only 工具（优先于默认 brew bin）
    if [[ -n "$HOMEBREW_PREFIX" ]]; then
        path_prepend_if_exists "$HOMEBREW_PREFIX/opt/mysql-client/bin"
        path_prepend_if_exists "$HOMEBREW_PREFIX/opt/rustup/bin"
    fi
fi

# 通用工具链与用户级 bin（优先级高于系统与 Homebrew 默认路径）
if [[ -x "$HOME/.cargo/bin/cargo" ]]; then
    path_prepend_if_exists "$HOME/.cargo/bin"
fi
if command_exists mise; then
    path_prepend_if_exists "${XDG_DATA_HOME:-$HOME/.local/share}/mise/shims"
fi
path_prepend_if_exists "$HOME/bin"
path_prepend_if_exists "$HOME/.local/bin"
