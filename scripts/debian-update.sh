#!/bin/bash

# =============================================================================
# Universal Linux Updater
# Author: Denzil Josteve Fernandes
# License: MIT
# Repository: https://github.com/denziljosteve/universal-linux-updater
# =============================================================================

# Debian-Based Linux Updater
# Supports:
# - Debian
# - Ubuntu
# - Linux Mint
# - Pop!_OS
# - Zorin OS
# - KDE Neon
# - Elementary OS

gnome-terminal -- bash -c "

echo 'Updating Debian-based system...'

# Refresh package lists
sudo apt update &&

# Install available updates
sudo apt upgrade -y &&

# Remove unnecessary packages
sudo apt autoremove -y &&

# Clean outdated package cache
sudo apt autoclean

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