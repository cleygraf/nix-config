#!/bin/sh
echo "Running update ..."
echo "\nUpdating nix channels ..."
nix-channel --update
#sudo nix-channel --update
echo "\nUpdating homebrew ..."
brew update --auto-update
brew upgrade && brew upgrade --cask && brew cleanup
echo "\nSwitching darwin configuartion ..."
sudo darwin-rebuild switch # -I darwin-config=$HOME/.dotfiles/user/darwin-configuration.nix
echo "\nSwitching home-manager configuration ..."
home-manager switch
echo "Done"
echo " "
