# plugins.zsh：zi 插件与补全配置（不可用时直接跳过）

# EDITOR=nvim 会使 Zsh 默认选用 viins；统一使用 Emacs 命令行键位（不依赖 zi）。
bindkey -e

# 基础补全样式（大小写不敏感匹配）
zstyle ':completion:*' matcher-list 'm:{a-zA-Z}={A-Za-z}'

# zi 不可用 → 安静返回，不阻塞 shell
(( ${+functions[zi]} )) || return

# 常用 CLI 的社区补全集合与 OMZ snippets（延迟加载，先于 compinit）
zi ice wait lucid blockf
zi light zsh-users/zsh-completions

zi ice wait lucid
zi snippet OMZP::sudo
zi ice wait lucid
zi snippet OMZP::vscode

# fzf-tab 配套样式与延迟初始化（需在 compinit 后、autosuggestions / syntax-highlighting 前）
zstyle ':completion:*' menu no
zstyle ':completion:*:descriptions' format '[%d]'
zstyle ':completion:*' list-colors "${(s.:.)LS_COLORS}"
zi ice wait lucid atinit'zicompinit; zicdreplay'
zi light Aloxaf/fzf-tab

# 自动补全成对字符
zi ice wait lucid
zi light hlissner/zsh-autopair

# autosuggestions 优先于 syntax-highlighting 加载
ZSH_AUTOSUGGEST_STRATEGY=(history completion)
ZSH_AUTOSUGGEST_USE_ASYNC=1
zi ice wait lucid
zi light zsh-users/zsh-autosuggestions
zi ice wait lucid
zi light zsh-users/zsh-syntax-highlighting

# 输入内容后用上下键搜索历史（置于 syntax-highlighting 之后）
_zsh_bind_history_search() {
    bindkey '^[[A' history-substring-search-up
    bindkey '^[[B' history-substring-search-down
    bindkey '\eOA' history-substring-search-up
    bindkey '\eOB' history-substring-search-down
    unfunction _zsh_bind_history_search 2>/dev/null
}
zi ice wait lucid atload'_zsh_bind_history_search'
zi light zsh-users/zsh-history-substring-search
