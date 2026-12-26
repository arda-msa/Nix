{ config, ... }:

{
  flake.modules.nixos.neovim = {
    home-manager.sharedModules = [ config.flake.modules.homeManager.neovim ];

    programs.neovim = {
      enable = true;
      defaultEditor = true;
    };
  };

  flake.modules.homeManager.neovim = { pkgs, ... }: {
    home.packages = with pkgs; [
      gcc
      tree-sitter

      # Lua
      lua-language-server
      stylua

      # Nix
      nixd
      nixfmt
    ];

    programs.neovim = {
      enable = true;
      defaultEditor = true;
      sideloadInitLua = true;
    };
  };
}
