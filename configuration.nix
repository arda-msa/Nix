{ config, pkgs, ... }:

{
  imports = [
    ./boot.nix
    ./firefox.nix
    ./fonts.nix
    ./git.nix
    ./hardware-configuration.nix
    ./lazygit.nix
    ./locale.nix
    ./neovim.nix
    ./networking.nix
    ./nh.nix
    ./nix.nix
    ./packages.nix
    ./users.nix
  ];

  networking.hostName = "akdeniz"; # Define your hostname.

  # https://nixos.org/manual/nixos/stable/options#opt-system.stateVersion
  system.stateVersion = "26.11"; # Did you read the comment?
}
