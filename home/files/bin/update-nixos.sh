#!/bin/sh
echo "Running system update ..."
sudo rsync -tvr $HOME/.dotfiles/system/etc/nixos/* /etc/nixos
sudo nix-channel --update
sudo nixos-rebuild switch
echo "Done"
echo " "
echo "Updating user environment ..."
nix-channel --update
home-manager switch
echo "Done"
echo " "
