{
  flake.modules.homeManager.delta = { pkgs, ... }: {
    programs.delta = {
      enable = true;
      enableGitIntegration = true;

      options = {
        line-numbers = true;
        navigate = true;
        side-by-side = false;
        syntax-theme = "tokyonight_night"; # Theme file is added in bat.nix
      };
    };

    # Diff Colors: Tokyo Night (Night) by Folke
    programs.git.includes = [
      { path = "${pkgs.vimPlugins.tokyonight-nvim}/extras/delta/tokyonight_night.gitconfig"; }
    ];
  };
}
