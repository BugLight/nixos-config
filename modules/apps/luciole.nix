{inputs, ...}: {
  flake.modules.homeManager.luciole = {pkgs, ...}: {
    imports = [inputs.luciole.homeModules.default];

    programs.luciole = {
      enable = true;

      settings = {
        browser = {
          view_mode = "grid";
          show_hidden = false;
        };
      };
    };

    xdg.portal = {
      extraPortals = [inputs.luciole.packages.${pkgs.stdenv.hostPlatform.system}.default];
      config.common."org.freedesktop.impl.portal.FileChooser" = "luciole";
    };
  };
}
