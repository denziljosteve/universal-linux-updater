#!/bin/bash

# =============================================================================
# Universal Linux Updater
# Author: Denzil Josteve Fernandes
# License: MIT
# Repository: https://github.com/denziljosteve/universal-linux-updater
# =============================================================================

# Universal Linux Updater
# Supports:
# - Debian/Ubuntu/Linux Mint/Pop!_OS
# - Fedora/RHEL/Rocky/AlmaLinux
# - Arch Linux/EndeavourOS/Manjaro
# - openSUSE Leap/Tumbleweed
#
# Features:
# - Automatic distribution detection
# - Flatpak updates
# - Arch AUR support (yay/paru)
# - Opens a separate terminal window

gnome-terminal -- bash -c '

# Detect Debian-based distributions
if command -v apt >/dev/null 2>&1; then
    echo "Detected Debian-based system"

    sudo apt update &&
    sudo apt upgrade -y &&
    sudo apt autoremove -y &&
    sudo apt autoclean

# Detect Fedora-based distributions
elif command -v dnf >/dev/null 2>&1; then
    echo "Detected Fedora-based system"

    sudo dnf upgrade --refresh -y &&
    sudo dnf autoremove -y &&
    sudo dnf clean all

# Detect Arch-based distributions
elif command -v pacman >/dev/null 2>&1; then
    echo "Detected Arch-based system"

    # Update AUR packages if yay is installed
    if command -v yay >/dev/null 2>&1; then
        yay -Syu --noconfirm

    # Update AUR packages if paru is installed
    elif command -v paru >/dev/null 2>&1; then
        paru -Syu --noconfirm

    # Otherwise update official repositories only
    else
        sudo pacman -Syu --noconfirm
    fi

# Detect openSUSE distributions
elif command -v zypper >/dev/null 2>&1; then
    echo "Detected openSUSE system"

    sudo zypper refresh &&
    sudo zypper update -y

# Unknown distribution
else
    echo "Unsupported package manager detected."
fi

# Update Flatpak applications if Flatpak is installed
if command -v flatpak >/dev/null 2>&1; then
    echo
    echo "Updating Flatpaks..."
    flatpak update -y
fi

echo
echo "System maintenance completed."
echo "Press Enter to close..."
read
'