{
  flake.modules.nixos.fish = {
    programs.fish.enable = true;
  };

  flake.modules.homeManager.fish = { pkgs, ... }: {
    programs.fish = {
      enable = true;

      functions.fish_greeting = "";

      interactiveShellInit = ''
        fish_config theme choose tokyonight_night
      '';

      plugins = [
        {
          name = "autopair";
          src = pkgs.fishPlugins.autopair.src;
        }
        {
          name = "done";
          src = pkgs.fishPlugins.done.src;
        }
      ];
    };

    xdg.configFile."fish/themes/tokyonight_night.theme".source =
      "${pkgs.vimPlugins.tokyonight-nvim}/extras/fish_themes/tokyonight_night.theme";
  };
}
