{
  flake.modules.homeManager.zathura = {
    programs.zathura = {
      enable = true;

      options = {
        recolor-keephue = true;
      };

      extraConfig = ''
        include noctaliarc
      '';
    };
  };
}
