{
  flake.modules.homeManager.zathura = {
    programs.zathura = {
      enable = true;

      options = {
        adjust-open = "width";
        recolor-keephue = true;
        scroll-page-aware = true;
        scroll-step = 100;
        selection-clipboard = "clipboard";
        statusbar-home-tilde = true;
      };

      extraConfig = ''
        include noctaliarc
      '';
    };
  };
}
