{ config, ... }:

{
  flake.modules.nixos.umbriel = {
    home-manager.sharedModules = [ config.flake.modules.homeManager.umbriel ];

    programs.umbriel.enable = true;
  };

  flake.modules.homeManager.umbriel = { config, ... }: {
    xdg.configFile."umbriel".source =
      config.lib.file.mkOutOfStoreSymlink "${config.home.homeDirectory}/Nix/config/umbriel";
  };
}
