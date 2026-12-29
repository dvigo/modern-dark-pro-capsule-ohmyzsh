#!/bin/bash

# ------------------------------------------------------------------------------
# Modern Dark Pro Capsule Zsh Theme - Installation Script
# Symlinks the theme to the Oh My Zsh custom themes directory and optionally
# launches the interactive configuration wizard.
#
# Usage:
#   ./install.sh              Install symlink and launch interactive wizard
#   ./install.sh --no-wizard  Install symlink only (skip interactive wizard)
# ------------------------------------------------------------------------------

set -e

THEME_NAME="modern-dark-pro-capsule"
THEME_FILE="${THEME_NAME}.zsh-theme"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
LAUNCH_WIZARD=true

for arg in "$@"; do
    case "$arg" in
        --no-wizard) LAUNCH_WIZARD=false ;;
        -h|--help)
            echo "Usage: ./install.sh [--no-wizard]"
            echo "  --no-wizard   Create the Oh My Zsh theme symlink without launching wizard.sh"
            exit 0
            ;;
    esac
done

# Define destination directory
ZSH_CUSTOM="${ZSH_CUSTOM:-$HOME/.oh-my-zsh/custom}"
DEST_DIR="${ZSH_CUSTOM}/themes"
DEST_FILE="${DEST_DIR}/${THEME_FILE}"
SOURCE_FILE="${SCRIPT_DIR}/${THEME_FILE}"

echo "🎨 Installing Modern Dark Pro Capsule Zsh Theme..."

# Check if Oh My Zsh is installed
if [ ! -d "$ZSH_CUSTOM" ]; then
    echo "❌ Error: Oh My Zsh custom directory not found at: $ZSH_CUSTOM"
    echo "Please install Oh My Zsh first, or load the theme directly in pure Zsh:"
    echo "  source \"${SCRIPT_DIR}/${THEME_NAME}.plugin.zsh\""
    exit 1
fi

# Create custom/themes directory if it doesn't exist
mkdir -p "$DEST_DIR"

# Handle existing theme file idempotently
if [ -L "$DEST_FILE" ] && [ "$(readlink "$DEST_FILE")" = "$SOURCE_FILE" ]; then
    echo "✅ Theme symlink already up to date at: $DEST_FILE"
elif [ -L "$DEST_FILE" ] || [ -f "$DEST_FILE" ]; then
    echo "⚠️  Existing theme file found at: $DEST_FILE"
    read -p "Do you want to overwrite it? [y/N] " -n 1 -r
    echo ""
    if [[ ! $REPLY =~ ^[Yy]$ ]]; then
        echo "Installation cancelled."
        exit 0
    fi
    rm -f "$DEST_FILE"
    echo "🔗 Creating symlink to theme file..."
    ln -s "$SOURCE_FILE" "$DEST_FILE"
else
    echo "🔗 Creating symlink to theme file..."
    ln -s "$SOURCE_FILE" "$DEST_FILE"
fi

echo "✅ Modern Dark Pro Capsule Zsh Theme installed successfully!"

if [ "$LAUNCH_WIZARD" = true ]; then
    echo ""
    echo "🧙 Launching interactive configuration wizard..."
    echo ""
    exec "${SCRIPT_DIR}/wizard.sh"
else
    echo ""
    echo "Set ZSH_THEME=\"${THEME_NAME}\" in ~/.zshrc or run ./wizard.sh anytime to configure."
fi
