{
  flake.modules.homeManager.firefox = {
    config,
    pkgs,
    ...
  }: {
    programs.firefox = {
      enable = true;

      configPath = "${config.xdg.configHome}/mozilla/firefox";

      policies = {
        AppAutoUpdate = false;
        DisableTelemetry = true;
        DisableFirefoxStudies = true;
        DisablePocket = true;
        DontCheckDefaultBrowser = true;
        OfferToSaveLogins = false;
        EnableTrackingProtection = {
          Value = true;
          Locked = false; # lets you override per site
          Cryptomining = true;
          Fingerprinting = true;
        };
        UserMessaging = {
          ExtensionRecommendations = false;
          SkipOnboarding = true;
          MoreFromMozilla = false;
        };
      };

      profiles.default = {
        search = {
          default = "ddg";
          privateDefault = "ddg";
          engines = {
            google.metaData.hidden = true;
            bing.metaData.hidden = true;

            perplexity.metaData.alias = "pp";

            "Nix Options" = {
              definedAliases = ["@no"];
              icon = "${pkgs.nixos-icons}/share/icons/hicolor/scalable/apps/nix-snowflake.svg";
              urls = [{template = "https://search.nixos.org/options?channel=unstable&query={searchTerms}";}];
            };

            "Nix Packages" = {
              definedAliases = ["@np"];
              icon = "${pkgs.nixos-icons}/share/icons/hicolor/scalable/apps/nix-snowflake.svg";
              urls = [{template = "https://search.nixos.org/packages?channel=unstable&query={searchTerms}";}];
            };
          };
          force = true;
        };

        settings = {
          "app.shield.optoutstudies.enabled" = false;
          "browser.aboutConfig.showWarning" = false;
          "browser.discovery.enabled" = false;
          "browser.startup.page" = 3; # restore previous session
          "browser.translations.neverTranslateLanguages" = "ru";
          "datareporting.healthreport.uploadEnabled" = false;
          "datareporting.policy.dataSubmissionEnabled" = false;
          "extensions.autoDisableScopes" = 0; # auto-enable declared extensions
          "privacy.trackingprotection.enabled" = true;
          "privacy.trackingprotection.emailtracking.enabled" = true;
          "widget.use-xdg-desktop-portal.file-picker" = 1; # native file chooser
        };
      };
    };

    xdg.mimeApps.associations.added = {
      "application/pdf" = ["firefox.desktop"];
      "application/x-pdf" = ["firefox.desktop"];
    };
  };
}
