# detect.zsh：导出平台标识

typeset -gx ZSH_PLATFORM="unknown"

case "$(uname -s 2>/dev/null)" in
    Darwin) ZSH_PLATFORM="macos" ;;
    Linux)  ZSH_PLATFORM="linux" ;;
esac
