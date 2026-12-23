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
      wrapperFeatures.gtk = true;

      config = {
        defaultWorkspace = "1";
        modifier = "Mod4";

        floating.titlebar = true;

        focus = {
          followMouse = "always";
          mouseWarping = true;
          newWindow = "focus";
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
      '';
    };

    home.packages = with pkgs; [
      wl-clipboard # wl-copy and wl-paste for copy/paste from stdin / stdout
    ];
  };
}
