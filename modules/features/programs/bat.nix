{
  flake.modules.nixos.bat = { pkgs, ... }: {
    programs.bat = {
      enable = true;

      extraPackages = with pkgs.bat-extras; [
        batman
      ];
    };
  };
}
