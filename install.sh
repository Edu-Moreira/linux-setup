#!/usr/bin/env bash
set -e

echo "🚀 Bootstrap Linux setup"

# APT
sudo apt update
xargs -a packages/apt.txt sudo apt install -y

# Dotfiles
mkdir -p ~/.config
ln -sf ~/linux-setup/dotfiles/i3 ~/.config/i3
ln -sf ~/linux-setup/dotfiles/kitty ~/.config/kitty
ln -sf ~/linux-setup/dotfiles/picom ~/.config/picom
ln -sf ~/linux-setup/dotfiles/polybar ~/.config/polybar
ln -sf ~/linux-setup/dotfiles/rofi ~/.config/rofi

# Scripts
mkdir -p ~/.local/bin
ln -sf ~/linux-setup/scripts/bin ~/.local/bin

echo "✅ Configurações aplicadas"
