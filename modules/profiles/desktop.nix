{ self, ... }:

{
  flake.modules.nixos.desktop = {
    imports = with self.modules.nixos; [
      audio
      bluetooth
      firefox
      helium
      localsend
      nautilus
      niri
      noctalia-greeter
      podman
      power
      storage
      umbriel
    ];
  };

  flake.modules.homeManager.desktop = {
    imports = with self.modules.homeManager; [
      calibre
      cue
      distrobox
      gallery-dl
      ghostty
      helix
      kitty
      lazygit
      libreoffice
      media-packages
      mpv
      niri
      noctalia
      obsidian
      prismlauncher
      qbittorrent
      spicetify
      spotify-player
      swayimg
      wiremix
      yt-dlp
      zathura
      zen-browser
    ];
  };
}
