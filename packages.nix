{ pkgs, ... }:

{
  # https://search.nixos.org/
  environment.systemPackages = with pkgs; [
    btop
  ];
}
