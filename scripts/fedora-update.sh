#!/bin/bash

# =============================================================================
# Universal Linux Updater
# Author: Denzil Josteve Fernandes
# License: MIT
# Repository: https://github.com/denziljosteve/universal-linux-updater
# =============================================================================

# Fedora-Based Linux Updater
# Supports:
# - Fedora
# - Nobara
# - Rocky Linux
# - AlmaLinux
# - RHEL

gnome-terminal -- bash -c "

echo 'Updating Fedora-based system...'

# Refresh repositories and install updates
sudo dnf upgrade --refresh -y &&

# Remove unused dependencies
sudo dnf autoremove -y &&

# Clean cached packages and metadata
sudo dnf clean all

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