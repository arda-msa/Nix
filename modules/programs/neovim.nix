{ config, ... }:

{
  flake.modules.nixos.neovim = {
    home-manager.sharedModules = [ config.flake.modules.homeManager.neovim ];

    programs.neovim = {
      enable = true;
      defaultEditor = true;
    };
  };

  flake.modules.homeManager.neovim = { config, pkgs, ... }: {
    programs.neovim = {
      enable = true;
      defaultEditor = true;
      sideloadInitLua = true;

      extraPackages = with pkgs; [
        gcc
        tree-sitter
      ];
    };

    xdg.configFile."nvim".source =
      config.lib.file.mkOutOfStoreSymlink "${config.home.homeDirectory}/Nix/config/nvim";
  };
}
