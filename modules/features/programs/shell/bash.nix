{ config, ... }:

{
  flake.modules.nixos.bash = {
    home-manager.sharedModules = [ config.flake.modules.homeManager.bash ];

    programs.bash.enable = true;
  };

  flake.modules.homeManager.bash = {
    programs.bash.enable = true;
  };
}
