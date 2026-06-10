#!/bin/bash

# =============================================================================
# Universal Linux Updater
# Author: Denzil Josteve Fernandes
# License: MIT
# Repository: https://github.com/denziljosteve/universal-linux-updater
# =============================================================================

# Arch-Based Linux Updater
# Supports:
# - Arch Linux
# - EndeavourOS
# - Manjaro
# - Garuda Linux
# - CachyOS

gnome-terminal -- bash -c "

echo 'Updating Arch-based system...'

# Use yay if available
if command -v yay >/dev/null 2>&1; then
    yay -Syu --noconfirm

# Use paru if available
elif command -v paru >/dev/null 2>&1; then
    paru -Syu --noconfirm

# Otherwise use pacman
else
    sudo pacman -Syu --noconfirm
fi

# Update Flatpak applications if installed
if command -v flatpak >/dev/null 2>&1; then
    echo
    echo 'Updating Flatpaks...'
    flatpak update -y
fi

echo
echo 'Update completed.'
echo 'Press Enter to close...'
read
"