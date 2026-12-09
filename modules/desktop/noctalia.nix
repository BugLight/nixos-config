{
  inputs,
  lib,
  ...
}: {
  flake.modules.nixos.noctalia-greeter = {
    imports = [inputs.noctalia-greeter.nixosModules.default];

    services.displayManager.noctalia-greeter = {
      enable = true;
      settings.appearence.hide_logo = true;
    };

    security.pam.services.login.fprintAuth = false;
  };

  flake.modules.homeManager.noctalia = {
    config,
    pkgs,
    ...
  }: {
    # import the home manager module
    imports = [
      inputs.noctalia.homeModules.default
    ];

    # configure options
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
          default.path = ./sway/wallpaper.png;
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

    # configure wayland compositor
    wayland.windowManager.sway.config = {
      bars = lib.mkForce [];

      startup = [
        {
          command = "noctalia";
          always = true;
        }
      ];

      keybindings = lib.mkOptionDefault {
        XF86MonBrightnessUp = "exec noctalia msg brightness-up";
        XF86MonBrightnessDown = "exec noctalia msg brightness-down";
        XF86AudioRaiseVolume = "exec noctalia msg volume-up";
        XF86AudioLowerVolume = "exec noctalia msg volume-down";
        XF86AudioMute = "exec noctalia msg volume-mute";
        XF86AudioMicMute = "exec noctalia msg mic-mute";
        "Ctrl+Shift+3" = "exec noctalia msg screenshot-fullscreen";
        "Ctrl+Shift+4" = "exec noctalia msg screenshot-region";
        "Ctrl+Shift+l" = "exec noctalia msg session lock";
      };

      menu = "noctalia msg panel-open launcher";

      window.titlebar = false;
    };
  };
}
