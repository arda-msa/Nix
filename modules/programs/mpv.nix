{
  flake.modules.homeManager.mpv = { pkgs, ... }: {
    programs.mpv = {
      enable = true;

      scripts = with pkgs.mpvScripts; [
        modernz
        thumbfast
      ];

      config = {
        # General
        keep-open = "yes";
        save-position-on-quit = "yes";

        # Video
        gpu-api = "auto";
        hwdec = "auto-safe";
        vo = "gpu-next";

        # Subtitles
        sub-auto = "fuzzy";
        sub-bold = "yes";
        sub-font-size = 40;

        # OSD & OSC
        border = "no";
        cursor-autohide = 300;
        cursor-autohide-fs-only = "yes";
        hr-seek = "yes";
        osc = "no";
        osd-bar = "no";
        osd-duration = 1000;
        osd-level = 1;

        # Screenshots
        screenshot-directory = "~/Pictures/MPV-Screenshots";
        screenshot-format = "png";
        screenshot-png-compression = 7;
        screenshot-template = "%f-%wH.%wM.%wS.%wT-#%#00n";
      };
    };
  };
}
