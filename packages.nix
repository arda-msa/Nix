{ pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    btop
    fd
    fzf
    ripgrep
    yazi
  ];
}
