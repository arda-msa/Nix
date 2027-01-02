{
  flake.modules.homeManager.yazi = { pkgs, ... }: {
    home.packages = with pkgs; [
      exiftool
    ];

    programs.yazi = {
      enable = true;

      settings = {
        mgr = {
          sort_by = "natural";
          sort_sensitive = false;
          sort_dir_first = true;
          linemode = "none";
          show_hidden = false;
          show_symlink = true;
        };

        opener.open = [
          {
            run = "xdg-open %s1";
            orphan = true;
            desc = "Open";
            for = "linux";
          }
        ];

        plugin.prepend_fetchers = [
          {
            url = "*";
            run = "git";
            group = "git";
          }
          {
            url = "*/";
            run = "git";
            group = "git";
          }
        ];

        preview = {
          wrap = "no";
        };
      };

      flavors = {
        tokyo-night = pkgs.fetchFromGitHub {
          owner = "BennyOe";
          repo = "tokyo-night.yazi";
          rev = "8e6296f14daff24151c736ebd0b9b6cd89b02b03";
          hash = "sha256-LArhRteD7OQRBguV1n13gb5jkl90sOxShkDzgEf3PA0=";
        };
      };

      theme = {
        flavor = {
          dark = "tokyo-night";
          light = "tokyo-night";
        };
      };

      plugins = {
        full-border = {
          package = pkgs.yaziPlugins.full-border;
          setup = true;
        };
        git = {
          package = pkgs.yaziPlugins.git;
          setup = true;
          settings = {
            order = 1500;
          };
        };
        lazygit = pkgs.yaziPlugins.lazygit;
        open-git-remote = pkgs.fetchFromGitHub {
          owner = "larry-oates";
          repo = "open-git-remote.yazi";
          rev = "72158d607c01b63bc4eb5ac6fc0dc0691b41ce8c";
          hash = "sha256-DGiGn5NveIGU0BikQ9U3vPL2R/qo1VA9ZfElOwl6qPk=";
        };
        starship = {
          package = pkgs.yaziPlugins.starship;
          setup = true;
        };
      };

      initLua = ''
        Status:children_add(function(self)
          local h = self._current.hovered
          if h and h.link_to then
            return " -> " .. tostring(h.link_to)
          else
            return ""
          end
        end, 3300, Status.LEFT)
      '';

      keymap =
        let
          gitRoot = ''shell -- ya emit cd "$(git rev-parse --show-toplevel)"'';
        in
        {
          /*nixfmt:disable*/
          mgr.prepend_keymap = [
            { on = [ "g" "i" ]; run = "plugin lazygit";         desc = "Run lazygit"; }
            { on = [ "g" "n" ]; run = "cd ~/Notes";             desc = "Go to ~/Notes"; }
            { on = [ "g" "o" ]; run = "plugin open-git-remote"; desc = "Open git remote in browser"; }
            { on = [ "g" "p" ]; run = "cd ~/Projects";          desc = "Go to ~/Projects"; }
            { on = [ "g" "r" ]; run = gitRoot;                  desc = "Go to git repo root"; }
            { on = [ "g" "v" ]; run = "cd ~/Videos";            desc = "Go to ~/Videos"; }
            { on = [ "g" "w" ]; run = "cd ~/Work";              desc = "Go to ~/Work"; }
            { on = [ "g" "x" ]; run = "cd ~/Nix";               desc = "Go to ~/Nix"; }
          ];
          /*nixfmt:enable*/
        };
    };
  };
}
