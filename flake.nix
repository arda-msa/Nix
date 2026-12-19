{
  inputs = {
    nixpkgs.url = "https://channels.nixos.org/nixos-unstable/nixexprs.tar.zst";
  };

  outputs = { self, nixpkgs, ... }: {
    nixosConfigurations.akdeniz = nixpkgs.lib.nixosSystem {
      modules = [ ./configuration.nix ];
    };
  };
}
