{ inputs, ... }:

{
  flake.modules.nixos.neovim = {
    programs.neovim = {
      enable = true;
      defaultEditor = true;
    };
  };

  flake.modules.homeManager.neovim =
    {
      config,
      lib,
      pkgs,
      ...
    }:
    {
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

        (writeShellApplication {
          name = "tvim";
          runtimeEnv.NVIM_APPNAME = "tvim";
          text = ''
            exec ${lib.getExe pkgs.neovim} "$@"
          '';
        })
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
