{
  flake.modules.homeManager.thunderbird = {
    programs.thunderbird = {
      enable = true;
      languagePacks = [
        "en-US"
        "ru"
        "sr"
      ];
      profiles.default.isDefault = true;
    };
  };
}
