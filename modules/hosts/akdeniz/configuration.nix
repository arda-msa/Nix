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
      bash
      bat
      bluetooth
      boot
      firefox
      fonts
      fzf
      git
      helium
      homeManager
      intel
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
      storage
      umbriel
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

    home-manager.users.arda = config.flake.modules.homeManager.akdeniz;

    # https://nixos.org/manual/nixos/stable/options#opt-system.stateVersion
    system.stateVersion = "26.11"; # Did you read the comment?
  };

  flake.modules.homeManager.akdeniz = {
    imports = with config.flake.modules.homeManager; [
      lazygit
      starship
      yazi
    ];

    home.stateVersion = "27.05";
  };
}
