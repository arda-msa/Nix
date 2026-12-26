{ config, ... }:

{
  flake.modules.nixos.fish = {
    home-manager.sharedModules = [ config.flake.modules.homeManager.fish ];

    programs.fish.enable = true;
  };

  flake.modules.homeManager.fish = {
    programs.fish = {
      enable = true;

      interactiveShellInit = ''
        # Disable greeting
        set fish_greeting
      '';
    };
  };
}
