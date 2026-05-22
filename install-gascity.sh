#!/bin/bash
# Symlink gascity.zsh into Oh My Zsh's custom directory so it's sourced
# after the omz git plugin (which aliases `gc`).
#
# Run this once on a new machine after install.sh.

set -euo pipefail

THIS_DIR="$(cd "$(dirname "$0")" && pwd)"
SRC="$THIS_DIR/gascity.zsh"
DEST_DIR="${ZSH_CUSTOM:-$HOME/.oh-my-zsh/custom}"
DEST="$DEST_DIR/gascity.zsh"

if [ ! -d "$DEST_DIR" ]; then
    echo "Error: $DEST_DIR does not exist. Install Oh My Zsh first."
    exit 1
fi

if [ -L "$DEST" ] || [ -f "$DEST" ]; then
    echo "Removing existing $DEST"
    rm "$DEST"
fi

echo "Linking $SRC -> $DEST"
ln -s "$SRC" "$DEST"

echo "Done. Open a new shell or run 'source ~/.zshrc' to apply."
