{inputs, ...}: {
  flake.modules.homeManager.noctalia = {
    config,
    pkgs,
    ...
  }: {
    imports = [
      # Noctalia upstream module
      inputs.noctalia.homeModules.default

      # Compositor specific modules
      inputs.self.modules.homeManager.noctalia-mango
      inputs.self.modules.homeManager.noctalia-sway
    ];

    programs.noctalia = {
      enable = true;
      settings = {
        shell = {
          polkit_agent = true;
        };
        theme = {
          mode = "dark";
          source = "wallpaper";
          wallpaper_scheme = "muted";
        };
        wallpaper = {
          enabled = true;
          default.path = "${inputs.self}/wallpapers/flowers.png";
        };
        widget = {
          battery = {
            type = "battery";
            device = "auto";
          };

          # Brightness and volume percentages are too easily confused with
          # battery's ones
          brightness.enabled = false;
          volume.show_label = false;
        };
      };
    };
  };
}
