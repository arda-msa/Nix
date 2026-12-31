{
  flake.modules.homeManager.zathura = {
    programs.zathura = {
      enable = true;

      extraConfig = ''
        include noctaliarc
      '';
    };
  };
}
