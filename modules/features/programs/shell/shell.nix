{ config, ... }:

{
  flake.modules.nixos.shell = { pkgs, ... }: {
    imports = with config.flake.modules.nixos; [
      bash
      fish
    ];

    home-manager.sharedModules = [ config.flake.modules.homeManager.shell ];

    users.defaultUserShell = pkgs.fish;
  };

  flake.modules.homeManager.shell = {
    imports = with config.flake.modules.homeManager; [
      bash
      fish
    ];
  };
}
