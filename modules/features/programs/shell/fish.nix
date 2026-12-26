{ config, ... }:

{
  flake.modules.nixos.fish = { pkgs, ... }: {
    home-manager.sharedModules = [ config.flake.modules.homeManager.fish ];

    programs.fish.enable = true;
    users.defaultUserShell = pkgs.fish;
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
