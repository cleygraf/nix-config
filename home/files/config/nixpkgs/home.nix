{ config, pkgs, ... }:

{
  # Home Manager needs a bit of information about you and the
  # paths it should manage.
  home.username = "cleygraf";
  # Don't set `home.homeDirectory` to keep compatibility with LINUX *and* macOS
  home.homeDirectory = "/home/cleygraf";
 
  # This value determines the Home Manager release that your
  # configuration is compatible with. This helps avoid breakage
  # when a new Home Manager release introduces backwards
  # incompatible changes.
  #
  # You can update Home Manager without changing this value. See
  # the Home Manager release notes for a list of state version
  # changes in each release.
  home.stateVersion = "23.11s";

  # Let Home Manager install and manage itself.
  programs.home-manager.enable = true;

  # Fix an issue with the man pages (https://github.com/nix-community/home-manager/issues/254)
  manual.manpages.enable = false;

  imports = [ ../../home.nix ];


}

