{ config, pkgs, ... }:

{
  home.packages = with pkgs; [
    neovim
    vimPlugins.LazyVim
    gcc
  ];

  # dot files
  home.file.".config/nvim/init.lua".source = ./nvim/init.lua;
  home.file.".config/nvim/stylua.toml".source = ./nvim/stylua.toml;
  home.file."./.config/nvim/lua" = {
    source = ./nvim/lua;
    recursive = true;
  };
}
