{ ... }:

{
  imports = [
    ./audio.nix
    ./bat.nix
    ./bluetooth.nix
    ./boot.nix
    ./firefox.nix
    ./fonts.nix
    ./fzf.nix
    ./git.nix
    ./hardware-configuration.nix
    ./helium.nix
    ./intel.nix
    ./lazygit.nix
    ./locale.nix
    ./localsend.nix
    ./neovim.nix
    ./networking.nix
    ./nh.nix
    ./nix.nix
    ./noctalia.nix
    ./noctalia-greeter.nix
    ./packages.nix
    ./power.nix
    ./starship.nix
    ./storage.nix
    ./umbriel.nix
    ./users.nix
    ./yazi.nix
    ./zoxide.nix
    ./zram.nix
  ];

  networking.hostName = "akdeniz";

  # https://nixos.org/manual/nixos/stable/options#opt-system.stateVersion
  system.stateVersion = "26.11"; # Did you read the comment?
}
