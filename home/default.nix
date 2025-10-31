{ primaryUser, ... }:
{
  imports = [
    ./packages.nix
    ./git.nix
#    ./shell.nix
    ./files/programs/neovim/defaults.nix
    ./files/programs/tmux.nix
  ];

  # Enable nix-index and its command-not-found helper.
  programs.nix-index.enable = true;

  home = {
    username = primaryUser;
    stateVersion = "25.05";
    sessionVariables = {
      LANG = "en_US.UTF-8";
      LC_CTYPE = "en_US.UTF-8";
      LC_ALL = "en_US.UTF-8";
      EDITOR = "nvim";
      PAGER = "less -FirSwX";
    };

    # Include dotfiles
    #file.".bashrc".source = ./files/.bashrc;
    #file.".clenv".source = ./files/.clenv;
    #file.".clenv_zsh".source = ./files/.clenv_zsh;
    file.".gitconfig".source = ./files/.gitconfig;
    file.".profile".source = ./files/.profile;
    file.".zshrc".source = ./files/.zshrc;
    file.".zprofile".source = ./files/.zprofile;
    #file.".zshenv".source = ./files/.zshrc;
    file.".ssh/config".source = ./files/.ssh/config.classic;
    file.".config/zellij".source = ./files/config/zellij;
    file."bin".source = ./files/bin;
    # Some gui Tools
    file.".alacritty.yml".source = ./files/.alacritty.yml;
    #file.".config/remmina/remmina.pref".source = ./files/config/remmina/remmina.pref;
    file.".config/kitty".source = ./files/config/kitty;
    file.".config/mc/ini".source = ./files/programs/mc/ini;
    file.".local/share/mc/skins".source = ./files/programs/mc/skins;

    # Moved to a dedicated nix config (see imports section below)
    #file.".config/nvim".source = ./files/config/nvim;
    #file.".tmux.conf".source = ./files/.tmux.conf;

    # create .hushlogin file to suppress login messages
    file.".hushlogin".text = "";
  };
}
