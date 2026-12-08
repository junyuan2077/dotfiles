#!/usr/bin/env bash
set -euo pipefail

DOTFILES_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

link_path() {
    local src="$1"
    local dst="$2"

    mkdir -p "$(dirname "$dst")"

    if [ -L "$dst" ] && [ "$(readlink "$dst")" = "$src" ]; then
        printf '[ok] %s -> %s\n' "$dst" "$src"
        return 0
    fi

    if [ -e "$dst" ] || [ -L "$dst" ]; then
        local backup="${dst}.bak.$(date +%Y%m%d%H%M%S)"
        mv "$dst" "$backup"
        printf '[backup] %s -> %s\n' "$dst" "$backup"
    fi

    ln -s "$src" "$dst"
    printf '[link] %s -> %s\n' "$dst" "$src"
}

# 1. Bash
BASHRC="$HOME/.bashrc"
BASH_LINE='[ -r "$HOME/.dotfiles/bash/init.bash" ] && source "$HOME/.dotfiles/bash/init.bash"'
if [ -f "$BASHRC" ] && grep -qF '.dotfiles/bash/init.bash' "$BASHRC"; then
    printf '[ok] %s already sources bash/init.bash\n' "$BASHRC"
else
    printf '\n%s\n' "$BASH_LINE" >> "$BASHRC"
    printf '[update] added bash/init.bash to %s\n' "$BASHRC"
fi

# 2. tmux
link_path "$DOTFILES_DIR/tmux/tmux.conf" "$HOME/.tmux.conf"

# 3. Neovim
link_path "$DOTFILES_DIR/nvim" "$HOME/.config/nvim"

# 4. Git
GIT_SHARED="$DOTFILES_DIR/git/gitconfig"
if git config --global --get-all include.path 2>/dev/null | grep -qxF "$GIT_SHARED"; then
    printf '[ok] ~/.gitconfig already includes %s\n' "$GIT_SHARED"
else
    git config --global --add include.path "$GIT_SHARED"
    printf '[update] added include.path %s to ~/.gitconfig\n' "$GIT_SHARED"
fi
