{ primaryUser, ... }:
{
  programs.git = {
    enable = true;
    userName = "Christoph Leygraf";
    userEmail = "christoph@leygraf.de";

    lfs.enable = true;

    ignores = [ "**/.DS_STORE" ];

    extraConfig = {
      github = {
        user = primaryUser;
      };
      init = {
        defaultBranch = "main";
      };
    };
  };
}
