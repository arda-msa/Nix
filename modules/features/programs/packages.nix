{
  flake.modules.nixos.packages = { pkgs, ... }: {
    environment.systemPackages = with pkgs; [
      adwaita-icon-theme
      btop
      eza
      fd
      ffmpeg
      imagemagick
      jq
      kitty
      leaf-markdown-viewer
      luciole
      qalculate-gtk
      qbittorrent
      ripgrep
      trash-cli
      tree
      wl-clipboard
      yt-dlp

      # Repo: https://codeberg.org/mikf/gallery-dl
      (gallery-dl.overridePythonAttrs (
        finalAttrs: previousAttrs: {
          version = "1.32.22";
          src = fetchFromCodeberg {
            owner = "mikf";
            repo = "gallery-dl";
            tag = "v${finalAttrs.version}";
            hash = "sha256-2Pj1bE+nt0kDX9iXxZvwwGl516VzGKmkfXRBToOczIY=";
          };
        }
      ))

      (writeShellApplication {
        name = "ns";
        runtimeInputs = with pkgs; [
          fzf
          nix-search-tv
        ];
        text = builtins.readFile "${pkgs.nix-search-tv.src}/nixpkgs.sh";
      })
    ];
  };
}
