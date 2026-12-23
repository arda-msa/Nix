{
  flake.modules.nixos.neovim = { pkgs, ... }: {
    environment.systemPackages = with pkgs; [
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
    };
  };
}
