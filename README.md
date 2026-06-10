# Universal Linux Updater

One-click update scripts for the major Linux distribution families.

This repository provides both a **universal updater** that automatically detects your Linux distribution and **distribution-specific update scripts** for users who prefer dedicated update commands.

The scripts update:

* System packages
* Package metadata
* Package caches
* Unused dependencies
* Flatpak applications (if installed)

Supported Linux families:

* Debian-based distributions
* Fedora-based distributions
* Arch-based distributions
* openSUSE distributions

---

# Supported Distributions

## Debian-Based

* Debian
* Ubuntu
* Linux Mint
* Pop!_OS
* Zorin OS
* KDE Neon
* Elementary OS
* Ubuntu Flavors

## Fedora-Based

* Fedora Workstation
* Fedora KDE
* Nobara
* Rocky Linux
* AlmaLinux
* RHEL

## Arch-Based

* Arch Linux
* EndeavourOS
* Manjaro
* Garuda Linux
* CachyOS

## openSUSE

* openSUSE Leap
* openSUSE Tumbleweed

---

# Features

* Automatic distribution detection
* Dedicated distro-specific scripts
* Flatpak updates
* Package cleanup
* Arch AUR support (yay and paru)
* Keyboard shortcut support
* Linux Mint Hot Corner support
* Custom terminal command support
* Open source
* MIT Licensed

---

# Repository Structure

```text
universal-linux-updater/
├── scripts/
│   ├── universal-update.sh
│   ├── debian-update.sh
│   ├── fedora-update.sh
│   ├── arch-update.sh
│   └── opensuse-update.sh
├── README.md
├── LICENSE
└── .gitignore
```

---

# Installation

Clone the repository:

```bash
git clone https://github.com/denziljosteve/universal-linux-updater.git
cd universal-linux-updater
```

Make all scripts executable:

```bash
chmod +x scripts/*.sh
```

Verify:

```bash
ls -l scripts
```

You should see executable permissions (`x`) for all scripts.

---

# Available Scripts

| Script              | Description                                   |
| ------------------- | --------------------------------------------- |
| universal-update.sh | Automatically detects your Linux distribution |
| debian-update.sh    | Debian, Ubuntu, Linux Mint, Pop!_OS           |
| fedora-update.sh    | Fedora, Nobara, Rocky, AlmaLinux              |
| arch-update.sh      | Arch Linux, EndeavourOS, Manjaro              |
| opensuse-update.sh  | openSUSE Leap and Tumbleweed                  |

---

# Running the Scripts

## Universal Script

Automatically detects the package manager installed on the system.

```bash
./scripts/universal-update.sh
```

---

## Debian-Based Systems

```bash
./scripts/debian-update.sh
```

---

## Fedora-Based Systems

```bash
./scripts/fedora-update.sh
```

---

## Arch-Based Systems

```bash
./scripts/arch-update.sh
```

---

## openSUSE Systems

```bash
./scripts/opensuse-update.sh
```

---

# What Each Script Does

## Debian-Based Systems

Refresh package lists:

```bash
sudo apt update
```

Install updates:

```bash
sudo apt upgrade -y
```

Remove unused dependencies:

```bash
sudo apt autoremove -y
```

Clean obsolete package cache:

```bash
sudo apt autoclean
```

Update Flatpak applications:

```bash
flatpak update -y
```

---

## Fedora-Based Systems

Refresh repositories and update packages:

```bash
sudo dnf upgrade --refresh -y
```

Remove unused dependencies:

```bash
sudo dnf autoremove -y
```

Clean cached metadata:

```bash
sudo dnf clean all
```

Update Flatpak applications:

```bash
flatpak update -y
```

---

## Arch-Based Systems

Update official repositories:

```bash
sudo pacman -Syu
```

If available:

```bash
yay -Syu
```

or

```bash
paru -Syu
```

will also update AUR packages.

Update Flatpak applications:

```bash
flatpak update -y
```

---

## openSUSE Systems

Refresh repositories:

```bash
sudo zypper refresh
```

Install updates:

```bash
sudo zypper update -y
```

Update Flatpak applications:

```bash
flatpak update -y
```

---

# Creating a Custom Terminal Command

Instead of typing:

```bash
./scripts/universal-update.sh
```

every time, you can create a simple command:

```bash
update
```

---

## Method 1: Bash Alias (Recommended)

Open:

```bash
nano ~/.bashrc
```

Add:

```bash
alias update="$HOME/universal-linux-updater/scripts/universal-update.sh"
```

Save and reload:

```bash
source ~/.bashrc
```

Now simply run:

```bash
update
```

from any terminal.

---

## Method 2: System-Wide Command

Copy the script into:

```bash
sudo cp scripts/universal-update.sh /usr/local/bin/update
```

Make executable:

```bash
sudo chmod +x /usr/local/bin/update
```

Verify:

```bash
which update
```

Expected output:

```text
/usr/local/bin/update
```

Now every terminal can run:

```bash
update
```

just like a native Linux command.

---

# Creating Keyboard Shortcuts

The updater can be launched using a keyboard shortcut.

Example:

```text
Ctrl + Alt + U
```

---

## GNOME

Used by:

* Ubuntu
* Fedora Workstation
* Pop!_OS

### Steps

1. Open Settings
2. Keyboard
3. Keyboard Shortcuts
4. Custom Shortcuts
5. Add Shortcut

Name:

```text
Update System
```

Command:

```bash
/home/USERNAME/universal-linux-updater/scripts/universal-update.sh
```

Assign:

```text
Ctrl + Alt + U
```

---

## KDE Plasma

Used by:

* KDE Neon
* Fedora KDE
* Kubuntu
* openSUSE KDE

### Steps

1. System Settings
2. Shortcuts
3. Custom Shortcuts
4. Add Command

Command:

```bash
/home/USERNAME/universal-linux-updater/scripts/universal-update.sh
```

Assign:

```text
Ctrl + Alt + U
```

---

## Cinnamon (Linux Mint)

### Steps

1. System Settings
2. Keyboard
3. Shortcuts
4. Custom Shortcuts
5. Add Custom Shortcut

Command:

```bash
/home/USERNAME/universal-linux-updater/scripts/universal-update.sh
```

Assign:

```text
Ctrl + Alt + U
```

---

## XFCE

Used by:

* Xubuntu
* Linux Lite

### Steps

1. Settings
2. Keyboard
3. Application Shortcuts
4. Add

Command:

```bash
/home/USERNAME/universal-linux-updater/scripts/universal-update.sh
```

Assign:

```text
Ctrl + Alt + U
```

---

## Finding Your Username

Use:

```bash
whoami
```

Example:

```text
USERNAME
```

Then:

```bash
/home/USERNAME/universal-linux-updater/scripts/universal-update.sh
```

---

# Linux Mint Hot Corner Setup

Linux Mint provides a Hot Corners feature that can launch the updater automatically when the mouse reaches a screen corner.

## Configure a Hot Corner

1. Open System Settings
2. Select Hot Corners
3. Choose a corner
4. Set Action:

```text
Run a Command
```

Command:

```bash
/home/USERNAME/universal-linux-updater/scripts/universal-update.sh
```

Replace USERNAME with your username.

Example:

```bash
/home/USERNAME/universal-linux-updater/scripts/universal-update.sh
```

Move the mouse to the configured corner and the update script will launch.

---

# Recommended Workflow

### Option 1

Use:

```bash
update
```

from any terminal.

---

### Option 2

Use:

```text
Ctrl + Alt + U
```

from anywhere in the desktop environment.

---

### Option 3

Linux Mint users can simply move the cursor to a configured Hot Corner.

---

# Troubleshooting

## Script does not run

Ensure executable permissions:

```bash
chmod +x scripts/*.sh
```

---

## Permission denied

Run:

```bash
chmod +x scripts/*.sh
```

again.

---

## Command not found

Check:

```bash
which update
```

If empty, recreate the alias or `/usr/local/bin/update`.

---

## Flatpak not updating

Verify Flatpak is installed:

```bash
flatpak --version
```

---

## Hot Corner does nothing

Verify the script path is correct:

```bash
ls -l /home/USERNAME/universal-linux-updater/scripts/
```

---

# Contributing

Contributions are welcome.

Feel free to:

* Open issues
* Submit pull requests
* Improve distribution support
* Improve documentation
* Add new package manager support

---

# License

MIT License

See the LICENSE file for details.
