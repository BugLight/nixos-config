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
      inputs.self.modules.homeManager.noctalia-sway
    ];

    # Use noctalia binary cache
    nix.settings = {
      extra-substituters = ["https://noctalia.cachix.org"];
      extra-trusted-public-keys = ["noctalia.cachix.org-1:pCOR47nnMEo5thcxNDtzWpOxNFQsBRglJzxWPp3dkU4="];
    };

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

          templates = {
            enable_builtin_templates = true;
            builtin_ids = [
              "luciole"
              "sway"
            ];
          };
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
