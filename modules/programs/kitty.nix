{
  flake.modules.homeManager.kitty = {
    programs.kitty = {
      enable = true;

      font = {
        name = "JetBrainsMono Nerd Font";
        size = 11;
      };

      themeFile = "tokyo_night_night";
    };
  };
}
