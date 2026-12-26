{
  flake.modules.nixos.fonts = { pkgs, ... }: {
    fonts.enableDefaultPackages = true;
    # Enables DejaVu, FreeFont, Gyre, Liberation, Unifont, Noto CJK & Emoji.

    fonts.packages = with pkgs; [
      adwaita-fonts
      nerd-fonts.jetbrains-mono
    ];

    fonts.fontconfig.defaultFonts = {
      sansSerif = [ "Adwaita Sans" ];
      serif = [ "Adwaita Sans" ];
      monospace = [ "JetBrainsMono Nerd Font" ];
      emoji = [ "Noto Color Emoji" ];
    };
  };
}
