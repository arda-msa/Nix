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
    home.packages = with pkgs; [
      gcc
      tree-sitter

      # Lua
      lua-language-server
      stylua

      # Nix
      nixd
      nixfmt

      # Python
      python3
    ];

    programs.neovim = {
      enable = true;
      defaultEditor = true;
      sideloadInitLua = true;
    };

    xdg.configFile."nvim".source =
      config.lib.file.mkOutOfStoreSymlink "${config.home.homeDirectory}/Nix/config/nvim";
  };
}
