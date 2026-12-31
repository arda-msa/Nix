{
  flake.modules.homeManager.lazygit = {
    programs.lazygit = {
      enable = true;

      settings = {
        git.diffRenderers = [
          { command = "delta --{{colorScheme}} --paging=never"; }
          { command = "delta --{{colorScheme}} --paging=never --side-by-side"; }
        ];

        gui = {
          nerdFontsVersion = "3";
          showFileIcons = true;

          # Theme: Tokyo Night (Night) by Folke
          theme = {
            activeBorderColor = [
              "#ff9e64"
              "bold"
            ];
            inactiveBorderColor = [ "#27a1b9" ];
            searchingActiveBorderColor = [
              "#ff9e64"
              "bold"
            ];
            optionsTextColor = [ "#7aa2f7" ];
            selectedLineBgColor = [ "#283457" ];
            cherryPickedCommitFgColor = [ "#7aa2f7" ];
            cherryPickedCommitBgColor = [ "#bb9af7" ];
            markedBaseCommitFgColor = [ "#7aa2f7" ];
            markedBaseCommitBgColor = [ "#e0af68" ];
            unstagedChangesColor = [ "#db4b4b" ];
            defaultFgColor = [ "#c0caf5" ];
          };
        };
      };
    };
  };
}
