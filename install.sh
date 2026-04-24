#!/bin/bash

# Update package list and upgrade existing packages
sudo apt update && sudo apt upgrade -y

# Install prerequisites for Nix
sudo apt install curl -y

# Install Nix package manager
sh <(curl -L https://nixos.org/nix/install)

# Setup Nix environment
. /home/$USER/.nix-profile/etc/profile.d/nix.sh

# Install Hyprland using Nix
nix-env -iA nixpkgs.hyprland

# Install additional packages for Hyprland (e.g. polybar, picom)
nix-env -iA nixpkgs.polybar nixpkgs.picom

# Optional: Install common utilities
sudo apt install git vim -y

# Print message indicating installation completion
echo "Installation complete! Reboot for changes to take effect."