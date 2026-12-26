{ inputs, ... }:

{
  flake.modules.nixos.spicetify =
    { pkgs, ... }:
    let
      spicePkgs = inputs.spicetify-nix.legacyPackages.${pkgs.stdenv.hostPlatform.system};
    in
    {
      imports = [
        inputs.spicetify-nix.nixosModules.default
      ];

      programs.spicetify = {
        enable = true;

        enabledExtensions = with spicePkgs.extensions; [
          allOfArtist
          bookmark
          fullAppDisplay
          history
          listPlaylistsWithSong
          savePlaylists
          shuffle
          skipStats
          sortPlay
        ];

        theme = spicePkgs.themes.tokyoNight;
        colorScheme = "Night";
      };
    };
}
