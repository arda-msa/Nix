{ config, pkgs, ... }:

{
  imports =
    [
      ./boot.nix
      ./firefox.nix
      ./fonts.nix
      ./git.nix
      ./hardware-configuration.nix
      ./locale.nix
      ./neovim.nix
      ./nix.nix
      ./packages.nix
      ./plasma.nix
      ./yazi.nix
    ];

  networking.hostName = "akdeniz"; # Define your hostname.

  networking.networkmanager.enable = true;

  users.users."arda" = {
    isNormalUser = true;
    description = "Arda";
    extraGroups = [ "networkmanager" "wheel" ];
    packages = with pkgs; [];
  };

  # https://nixos.org/manual/nixos/stable/options#opt-system.stateVersion
  system.stateVersion = "26.11"; # Did you read the comment?
}
