{ config, ... }:

{
  flake.modules.nixos.fish = { pkgs, ... }: {
    home-manager.sharedModules = [ config.flake.modules.homeManager.fish ];

    programs.fish.enable = true;
    users.defaultUserShell = pkgs.fish;
  };

  flake.modules.homeManager.fish = { pkgs, ... }: {
    programs.fish = {
      enable = true;

      interactiveShellInit = ''
        # Disable greeting
        set fish_greeting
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
