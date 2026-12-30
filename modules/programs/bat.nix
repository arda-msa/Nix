{
  flake.modules.homeManager.bat = { pkgs, ... }: {
    programs.bat = {
      enable = true;

      themes.tokyonight_night = {
        src = pkgs.vimPlugins.tokyonight-nvim;
        file = "extras/sublime/tokyonight_night.tmTheme";
      };

      config.theme = "tokyonight_night";

      extraPackages = with pkgs.bat-extras; [
        batman
      ];
    };
  };
}
