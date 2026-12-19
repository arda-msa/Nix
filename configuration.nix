{ config, pkgs, ... }:

{
  imports = [
    ./fonts.nix
    ./hardware-configuration.nix
    ./lazygit.nix
    ./locale.nix
    ./neovim.nix
    ./nh.nix
    ./packages.nix
  ];

  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;
  boot.kernelPackages = pkgs.linuxPackages_latest;

  networking.hostName = "akdeniz"; # Define your hostname.

  networking.networkmanager.enable = true;

  users.users."arda" = {
    isNormalUser = true;
    description = "Arda";
    extraGroups = [
      "networkmanager"
      "wheel"
    ];
    packages = with pkgs; [ ];
  };

  nixpkgs.config.allowUnfree = true;

  nix.settings.experimental-features = [
    "nix-command"
    "flakes"
  ];

  programs.git.enable = true;

  # https://nixos.org/manual/nixos/stable/options#opt-system.stateVersion
  system.stateVersion = "26.11"; # Did you read the comment?

}
