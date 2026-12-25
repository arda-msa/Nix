{
  flake.modules.homeManager.gallery-dl = { pkgs, ... }: {
    programs.gallery-dl = {
      enable = true;

      # Repo: https://codeberg.org/mikf/gallery-dl
      package = pkgs.gallery-dl.overridePythonAttrs (
        finalAttrs: old: {
          version = "1.32.22";
          src = pkgs.fetchFromCodeberg {
            owner = "mikf";
            repo = "gallery-dl";
            tag = "v${finalAttrs.version}";
            hash = "sha256-2Pj1bE+nt0kDX9iXxZvwwGl516VzGKmkfXRBToOczIY=";
          };
        }
      );
    };
  };
}
