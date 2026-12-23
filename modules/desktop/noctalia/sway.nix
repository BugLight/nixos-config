{lib, ...}: {
  flake.modules.homeManager.noctalia-sway = {config, ...}: {
    wayland.windowManager.sway = {
      config = {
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

        menu = "noctalia msg panel-toggle launcher";

        window.titlebar = false;
      };

      extraConfig = ''
        include "${config.xdg.configHome}/sway/noctalia"
      '';
    };
  };
}
