{
  flake.modules.nixos.packages = { pkgs, ... }: {
    environment.systemPackages = with pkgs; [
      adwaita-icon-theme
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
