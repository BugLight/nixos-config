{
  flake.modules.homeManager.libreoffice = {pkgs, ...}: {
    home.packages = with pkgs; [
      libreoffice-qt

      # Spellcheck packages
      hunspell
      hunspellDicts.en_US
      hunspellDicts.ru_RU
    ];
  };
}
