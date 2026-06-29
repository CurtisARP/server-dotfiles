#!/usr/bin/env sh
set -eu

DOTFILES_DIR="$HOME/.server-dotfiles"
HEADER=$(cat <<'EOF'
      ___       __   __         ___ 
|  | |__  |    /  ` /  \  |\/| |__  
|/\| |___ |___ \__, \__/  |  | |___ 
                                     
EOF
)


install_packages() {
    if command -v apt >/dev/null 2>&1; then
        sudo apt update
        sudo apt install -y \
            zsh git \
            neovim tmux fzf ripgrep

    elif command -v pacman >/dev/null 2>&1; then
        sudo pacman -Syu --needed --noconfirm \
            zsh git \
            neovim tmux fzf ripgrep

    elif command -v dnf >/dev/null 2>&1; then
        sudo dnf install -y \
            zsh git \
            neovim tmux fzf ripgrep

    else
        echo "Unsupported package manager."
        exit 1
    fi
}

create_dirs() {
    mkdir -p "$HOME/.config/zsh"
    mkdir -p "$HOME/.config/nvim"
    mkdir -p "$HOME/.config/tmux"
    mkdir -p "$HOME/.cache/zsh"
    mkdir -p "$HOME/.local/state/zsh"
}

link_files() {
    rm -f "$HOME/.zshenv"
    ln -sf "$DOTFILES_DIR/zsh/.zshenv" "$HOME/.zshenv"

    rm -f "$HOME/.config/zsh/.zshrc"
    ln -sf "$DOTFILES_DIR/zsh/.zshrc" "$HOME/.config/zsh/.zshrc"

    rm -f "$HOME/.config/nvim/init.lua"
    ln -sf "$DOTFILES_DIR/nvim/init.lua" "$HOME/.config/nvim/init.lua"

    rm -f "$HOME/.config/tmux/tmux.conf"
    ln -sf "$DOTFILES_DIR/tmux/tmux.conf" "$HOME/.config/tmux/tmux.conf"
}

change_shell() {
    ZSH_PATH="$(command -v zsh)"

    if [ "${SHELL:-}" != "$ZSH_PATH" ]; then
        chsh -s "$ZSH_PATH" || {
            echo "Could not change default shell automatically."
            echo "This is common on servers where chsh prompts for a password."
            echo "Run manually:"
            echo "  chsh -s $ZSH_PATH"
        }
    fi
}


echo "$HEADER"
install_packages
create_dirs
link_files
change_shell

echo "Done."
echo "Reconnect or run:"
echo "  exec zsh"
