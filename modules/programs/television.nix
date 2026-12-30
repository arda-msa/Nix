{ inputs, ... }:

{
  flake.modules.homeManager.television = { pkgs, ... }: {
    programs.television = {
      enable = true;
      package = inputs.nixpkgs-stable.legacyPackages.${pkgs.stdenv.hostPlatform.system}.television;
      enableBashIntegration = false;
      enableFishIntegration = false;

      settings.ui.theme = "tokyonight";
    };
  };
}
