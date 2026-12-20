{ pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    adwaita-icon-theme
    btop
    fd
    kitty
    ripgrep
    yazi
  ];
}
