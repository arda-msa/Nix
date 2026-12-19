{ pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    delta
  ];

  programs.git.enable = true;

  programs.lazygit = {
    enable = true;

    settings = {
      gui = {
        nerdFontsVersion = "3";
        showFileIcons = true;
      };
    };
  };
}
