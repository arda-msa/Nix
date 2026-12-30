{
  flake.modules.nixos.fish = {
    programs.fish.enable = true;
  };

  flake.modules.homeManager.fish = { pkgs, ... }: {
    programs.fish = {
      enable = true;

      functions.fish_greeting = "";

      interactiveShellInit = ''
        # Theme: Tokyo Night (Night) by Folke
        source ${pkgs.vimPlugins.tokyonight-nvim}/extras/fish/tokyonight_night.fish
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
  };
}
