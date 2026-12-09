export XDG_CONFIG_HOME="$HOME/.config"
# Load secrets if the file exists
[ -f ~/.zsh_secrets ] && source ~/.zsh_secrets

# Force a blinking block cursor on startup
echo -ne '\e[2 q'

# Homebrew (Apple Silicon or Intel)
if [ -x /opt/homebrew/bin/brew ]; then
  eval "$(/opt/homebrew/bin/brew shellenv)"
elif [ -x /usr/local/bin/brew ]; then
  eval "$(/usr/local/bin/brew shellenv)"
fi

# pipx and other user-installed tools
export PATH="$PATH:$HOME/.local/bin"

command -v starship >/dev/null && eval "$(starship init zsh)"

[ -f "$(brew --prefix)/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh" ] && \
  source "$(brew --prefix)/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh"

# --- MATRIX SCREENSAVER ---
# Number of seconds to wait before running the screensaver
TMOUT=600

# This function runs automatically when the timer hits 0
TRAPALRM() {
    # -s = screensaver mode (any key exits)
    # -b = bold characters (looks better on 3270)
    cmatrix -sb
}

# Make 'bat' use the Gruvbox theme
export BAT_THEME="gruvbox-dark"

# Make 'cat' command actually run 'bat'
alias cat="bat"

# To make it so that when you quit Yazi, your terminal stays in the folder you were looking at, you need a special shell function.
function y() {
	local tmp="$(mktemp -t "yazi-cwd.XXXXXX")"
	yazi "$@" --cwd-file="$tmp"
	if cwd="$(cat -- "$tmp")" && [ -n "$cwd" ] && [ "$cwd" != "$PWD" ]; then
		builtin cd -- "$cwd"
	fi
	rm -f -- "$tmp"
}

# fzf: Ctrl-R fuzzy history, Ctrl-T file search
if [ -f ~/.fzf.zsh ]; then
  source ~/.fzf.zsh
elif command -v fzf >/dev/null; then
  source <(fzf --zsh)
fi

# zoxide: `z <name>` jumps to frequent folders
command -v zoxide >/dev/null && eval "$(zoxide init zsh)"

# eza: file listings with icons
command -v eza >/dev/null && alias ll="eza -la --icons --git"

export PATH="$PATH:$HOME/.cargo/bin"
export XDG_CONFIG_HOME="$HOME/.config"
