{ inputs, self, ... }:

{
  flake.modules.nixos.umbriel = {
    home-manager.sharedModules = [ self.modules.homeManager.umbriel ];
    imports = [ inputs.umbriel.nixosModules.default ];

    programs.umbriel.enable = true;
  };

  flake.modules.homeManager.umbriel = { config, ... }: {
    xdg.configFile."umbriel".source =
      config.lib.file.mkOutOfStoreSymlink "${config.home.homeDirectory}/Nix/config/umbriel";
  };
}
