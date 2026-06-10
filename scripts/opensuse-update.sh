#!/bin/bash

# =============================================================================
# Universal Linux Updater
# Author: Denzil Josteve Fernandes
# License: MIT
# Repository: https://github.com/denziljosteve/universal-linux-updater
# =============================================================================

# openSUSE Linux Updater
# Supports:
# - openSUSE Leap
# - openSUSE Tumbleweed

gnome-terminal -- bash -c "

echo 'Updating openSUSE system...'

# Refresh repository metadata
sudo zypper refresh &&

# Install available updates
sudo zypper update -y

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