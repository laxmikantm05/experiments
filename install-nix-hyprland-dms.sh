#!/bin/bash

# Update package list and install dependencies
sudo apt update
sudo apt install -y curl gnupg2 git

# Install Nix
sh <(curl -L https://nixos.org/nix/install)

# Set up Nix environment
. /home/$USER/.nix-profile/etc/profile.d/nix.sh

# Install Home Manager
nix-shell '<home-manager>' -A install

# Install Hyprland using Home Manager
home-manager generations switch

# Install DankMaterialShell (DMS)
git clone https://github.com/DankMaterial/dank-material-shell.git $HOME/.dms
cd $HOME/.dms
chmod +x install.sh
./install.sh

# Confirm installation
echo "Nix, Home Manager, Hyprland, and DMS have been installed successfully!"