{
  flake.modules.nixos.lazygit = {
    programs.lazygit = {
      enable = true;

      settings = {
        gui = {
          nerdFontsVersion = "3";
          showFileIcons = true;
        };
      };
    };
  };
}
