#!/usr/bin/env sh
set -eu

REPO_URL="https://github.com/CurtisARP/server-dotfiles.git"
INSTALL_DIR="$HOME/.server-dotfiles"

if ! command -v git >/dev/null 2>&1; then
    echo "git is required but not installed."
    echo "Install git first, then rerun this script."
    exit 1
fi

if [ -d "$INSTALL_DIR/.git" ]; then
    echo "Updating existing dotfiles repo..."
    git -C "$INSTALL_DIR" pull --ff-only
else
    echo "Cloning dotfiles repo..."
    git clone "$REPO_URL" "$INSTALL_DIR"
fi

cd "$INSTALL_DIR"
chmod +x install.sh
./install.sh
