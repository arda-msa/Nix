{ pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    btop
    fd
    kitty
    ripgrep
    yazi
  ];
}
