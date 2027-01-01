{
  flake.modules.homeManager.xdg = { config, ... }: {
    home.preferXdgDirectories = true;

    xdg.enable = true;

    xdg.userDirs = {
      enable = true;
      createDirectories = true;
      extraConfig = {
        MISC = "${config.home.homeDirectory}/Misc";
        NOTES = "${config.home.homeDirectory}/Notes";
        WORK = "${config.home.homeDirectory}/Work";
      };
    };
  };
}
