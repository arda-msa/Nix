{ pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    btop
    fd
    fzf
    kitty
    ripgrep
    yazi
  ];
}
