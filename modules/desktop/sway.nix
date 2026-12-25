{
  inputs,
  lib,
  ...
}: {
  flake.modules.nixos.sway = {pkgs, ...}: {
    security.polkit.enable = true;

    # enable Sway window manager
    programs.sway = {
      enable = true;
      package = pkgs.swayfx;
      wrapperFeatures.gtk = true;
    };

    # XDG portal integration
    xdg.portal.wlr.enable = true;

    home-manager.sharedModules = [inputs.self.modules.homeManager.sway];
  };

  flake.modules.homeManager.sway = {
    config,
    pkgs,
    ...
  }: {
    wayland.windowManager.sway = {
      enable = true;
      checkConfig = false;
      package = pkgs.swayfx;
      wrapperFeatures.gtk = true;

      config = {
        defaultWorkspace = "1";
        modifier = "Mod4";

        # For keybinds to work on both layouts
        bindkeysToCode = true;

        floating.titlebar = true;

        focus = {
          followMouse = "always";
          mouseWarping = true;
          newWindow = "focus";
        };

        fonts = {
          names = [
            "FiraCode Nerd Font Mono"
            "DejaVu Sans Mono"
          ];
          size = 11.0;
          style = "Semi-Condensed";
        };

        gaps = {
          inner = 10;
          outer = 5;
        };

        input = {
          "type:keyboard" = {
            xkb_layout = "us,ru";
            xkb_options = "grp:win_space_toggle";
          };

          "type:touchpad" = {
            click_method = "clickfinger";
            clickfinger_button_map = "lrm";
            events = "disabled_on_external_mouse";
            natural_scroll = "enabled";
            tap = "disabled";
          };
        };

        keybindings = lib.mkOptionDefault {
          "Mod4+g" = "exec xdg-open $HOME";
        };

        terminal = config.terminal.package.meta.mainProgram;

        workspaceLayout = "tabbed";
      };

      extraConfig = ''
        bindgesture swipe:right workspace prev
        bindgesture swipe:left workspace next

        bindgesture pinch:inward \
          [floating con_id=__focused__ workspace=__focused__] \
            move window scratchpad; \
          [tiling con_id=__focused__ workspace=__focused__] \
            floating enable

        bindgesture pinch:outward \
          [tiling con_id=__focused__ workspace=__focused__] \
            fullscreen enable; \
          [floating con_id=__focused__ workspace=__focused__] \
            floating disable

        # SwayFX

        # requires swayfx >= 0.6
        # also seems to be unstable sometimes
        # animation_duration_ms 450

        shadows enable

        corner_radius 4

        blur enable
        blur_xray disable
        blur_radius 4
        blur_passes 2

        scratchpad_minimize disable
      '';
    };

    home.packages = with pkgs; [
      wl-clipboard # wl-copy and wl-paste for copy/paste from stdin / stdout
    ];
  };
}
