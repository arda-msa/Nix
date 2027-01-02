{
  flake.modules.nixos.packages = { pkgs, ... }: {
    environment.systemPackages = with pkgs; [
      adwaita-icon-theme
      fd
      ffmpeg
      imagemagick
      jq
      leaf-markdown-viewer
      luciole
      qalculate-gtk
      qbittorrent
      ripgrep
      trash-cli
      tsukimi
      tree
      wl-clipboard
      yt-dlp

      # Languages
      nixd
      nixfmt
      lua-language-server
      stylua
      python3
    ];
  };
}
