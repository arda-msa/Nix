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
    let
      neovim-nightly = inputs.neovim-nightly-overlay.packages.${pkgs.stdenv.hostPlatform.system}.default;
    in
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
            exec ${lib.getExe neovim-nightly} "$@"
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
