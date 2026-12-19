{
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
  };

  outputs = { self, nixpkgs, ... }: {
    nixosConfigurations.akdeniz = nixpkgs.lib.nixosSystem {
      modules = [ ./configuration.nix ];
    };
  };
}
