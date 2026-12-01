{ inputs, ... }:

{
  flake.modules.homeManager.zen-browser = {
    imports = [
      inputs.zen-browser.homeModules.beta
    ];

    programs.zen-browser = {
      enable = true;
      setAsDefaultBrowser = false;

      policies = {
        AutofillAddressEnabled = false;
        AutofillCreditCardEnabled = false;
        DisableAppUpdate = true;
        DisableFeedbackCommands = true;
        DisableFirefoxStudies = true;
        DisablePocket = true;
        DisableTelemetry = true;
        DontCheckDefaultBrowser = true;
        HardwareAcceleration = true;
        NoDefaultBookmarks = true;
        OfferToSaveLogins = false;

        ExtensionSettings = {
          # uBlock Origin
          "uBlock0@raymondhill.net" = {
            install_url = "https://addons.mozilla.org/firefox/downloads/latest/ublock-origin/latest.xpi";
            installation_mode = "force_installed";
            private_browsing = true;
          };

          # Bitwarden
          "{446900e4-71c2-419f-a6a7-df9c091e268b}" = {
            install_url = "https://addons.mozilla.org/firefox/downloads/latest/bitwarden-password-manager/latest.xpi";
            installation_mode = "force_installed";
          };

          # Floccus Bookmarks Sync
          "floccus@handmadeideas.org" = {
            install_url = "https://addons.mozilla.org/firefox/downloads/latest/floccus/latest.xpi";
            installation_mode = "force_installed";
          };

          # Auto Tab Discard
          "{c2c003ee-bd69-42a2-b0e9-6f34222cb046}" = {
            install_url = "https://addons.mozilla.org/firefox/downloads/latest/auto-tab-discard/latest.xpi";
            installation_mode = "normal_installed";
          };

          # FrankerFaceZ
          "frankerfacez@frankerfacez.com" = {
            install_url = "https://addons.mozilla.org/firefox/downloads/latest/frankerfacez/latest.xpi";
            installation_mode = "normal_installed";
          };

          # Reddit Enhancer
          "{46abbc04-ce38-475f-9ef8-e0a4a59d0c9f}" = {
            install_url = "https://addons.mozilla.org/firefox/downloads/latest/reddit-enhancer/latest.xpi";
            installation_mode = "normal_installed";
          };
        };

        # Extension Configuration
        "3rdparty".Extensions = {
          "uBlock0@raymondhill.net".adminSettings = {
            selectedFilterLists = [
              "adguard-cookies"
              "easylist"
              "easylist-newsletters"
              "easylist-annoyances"
              "easyprivacy"
              "plowe-0"
              "ublock-annoyances"
              "ublock-badware"
              "ublock-cookies-adguard"
              "ublock-filters"
              "ublock-privacy"
              "ublock-quick-fixes"
              "ublock-unbreak"
              "urlhaus-1"
              "user-filters"
            ];
          };
        };
      };

      profiles.default = {
        isDefault = true;

        keyboardShortcuts = [
          {
            id = "viewBookmarksToolbarKb";
            key = "b";
            modifiers = {
              control = true;
              shift = true;
            };
          }
          {
            id = "zen-compact-mode-show-sidebar";
            key = "s";
            modifiers.control = true;
          }
          {
            id = "zen-compact-mode-toggle";
            key = "s";
            modifiers = {
              control = true;
              alt = true;
            };
          }
        ];

        settings = {
          "browser.aboutConfig.showWarning" = false;
          "browser.toolbars.bookmarks.visibility" = "always";
          "browser.translations.automaticallyPopup" = false;
          "intl.accept_languages" = "en-US, en, tr";
          "media.ffmpeg.vaapi.enabled" = true;
          "zen.library.enabled" = false; # Use the old Library window.
          "zen.urlbar.replace-newtab" = false;
          "zen.view.compact.toolbar-hide-after-hover.duration" = 2000;
          "zen.view.show-newtab-button-top" = false;
          "zen.view.use-single-toolbar" = false;
        };
      };
    };
  };
}
