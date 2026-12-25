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

      settings = {
        /*nixfmt:disable*/
        extractor = {
          base-directory = "~/Downloads/gallery-dl/";
          archive = "~/.local/share/gallery-dl/archive.sqlite3";
          cookies = [ "firefox" ];
          sleep-request = [ 1.0 3.0 ];

          twitter = {
            directory = [ "twitter" "{user[name]}" ];
            filename = "{date:%Y%m%d}_{tweet_id}_{num}.{extension}";
            retweets = false;
            replies = true;
            videos = true;
            text-tweets = false;
            quoted = false;
            size = [ "orig" "large" ];
          };

          instagram = {
            directory = [ "instagram" "{username}" ];
            filename = "{date:%Y%m%d}_{shortcode}_{num}.{extension}";
            videos = true;
            include = [ "posts" "reels" ];
            sleep-request = [ 6.0 12.0 ];
          };

          tiktok = {
            cookies = null;
            directory = [ "tiktok" "{user}" ];
            filename = "{date:%Y%m%d}_{id}_{num}.{extension}";
            videos = true;
            audio = true;
            sleep-request = [ 3.0 8.0 ];
          };
        };

        downloader.retries = 3;
        /*nixfmt:enable*/
      };
    };
  };
}
