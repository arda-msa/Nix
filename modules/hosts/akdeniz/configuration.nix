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
      bluetooth
      boot
      firefox
      fonts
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
      shell
      spicetify
      storage
      umbriel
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
      bat
      btop
      delta
      eza
      fzf
      gallery-dl
      kitty
      lazygit
      mpv
      nix-search-tv
      nix-your-shell
      obsidian
      starship
      swayimg
      television
      xdg
      yazi
      zathura
      zoxide
    ];

    home.stateVersion = "27.05";
  };
}
