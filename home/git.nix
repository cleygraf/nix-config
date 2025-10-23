{ primaryUser, ... }:
{
  programs.git = {
    enable = true;
    settings.user.name = "Christoph Leygraf";
    settings.user.email = "christoph@leygraf.de";

    lfs.enable = true;

    ignores = [ "**/.DS_STORE" ];

    settings = {
      github = {
        user = primaryUser;
      };
      init = {
        defaultBranch = "main";
      };
    };
  };
}
