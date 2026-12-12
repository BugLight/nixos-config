{
  flake.modules.homeManager.thunderbird = {
    programs.thunderbird = {
      enable = true;
      languagePacks = [
        "en-US"
        "ru"
        "sr"
      ];
      policies = {
        DisableAppUpdate = true;
        DisableChat = true;
        DisableCommunity = true;
        DisableTelemetry = true;
      };
      profiles.default.isDefault = true;
    };
  };
}
