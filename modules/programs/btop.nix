{
  flake.modules.homeManager.btop = { pkgs, ... }: {
    programs.btop = {
      enable = true;

      settings = {
        color_theme = "tokyonight_night";
        proc_sorting = "memory";
        save_config_on_exit = false;
        theme_background = false;
        vim_keys = true;
      };
    };

    xdg.configFile."btop/themes/tokyonight_night.theme".source =
      "${pkgs.vimPlugins.tokyonight-nvim}/extras/btop/tokyonight_night.theme";
  };
}
