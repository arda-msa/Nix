{ config, ... }:

{
  flake.modules.nixos.git = {
    home-manager.sharedModules = [ config.flake.modules.homeManager.git ];

    programs.git.enable = true;
  };

  flake.modules.homeManager.git = {
    programs.git = {
      enable = true;

      settings = {
        user.name = "arda-msa";
        user.email = "arda.msa.de@gmail.com";
        init.defaultBranch = "main";
      };
    };
  };
}
