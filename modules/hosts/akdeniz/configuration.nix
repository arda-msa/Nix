{ config, inputs, ... }:

{
  flake.nixosConfigurations.akdeniz = inputs.nixpkgs.lib.nixosSystem {
    modules = [
      config.flake.modules.nixos.akdeniz
    ];
  };

  flake.modules.nixos.akdeniz = {
    imports = with config.flake.modules.nixos; [
      audio
      bat
      bluetooth
      boot
      firefox
      fonts
      fzf
      git
      helium
      intel
      lazygit
      locale
      localsend
      neovim
      networking
      nh
      nix
      noctalia
      noctalia-greeter
      packages
      power
      spicetify
      starship
      storage
      umbriel
      yazi
      zoxide
      zram
    ];

    networking.hostName = "akdeniz";

    users.users."arda" = {
      isNormalUser = true;
      description = "Arda";
      extraGroups = [
        "networkmanager"
        "wheel"
      ];
    };

    # https://nixos.org/manual/nixos/stable/options#opt-system.stateVersion
    system.stateVersion = "26.11"; # Did you read the comment?
  };
}
