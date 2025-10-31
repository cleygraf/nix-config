{
  pkgs,
  primaryUser,
  ...
}:
{
  networking.hostName = "mbp16m3-pl";

  # host-specific homebrew casks
  homebrew.casks = [
    # "slack"
  ];

  # host-specific home-manager configuration
  home-manager.users.${primaryUser} = {
    home.packages = with pkgs; [
    ];
  };
}
