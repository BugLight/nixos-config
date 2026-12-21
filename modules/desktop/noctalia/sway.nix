{lib, ...}: {
  flake.modules.homeManager.noctalia-sway = {
    wayland.windowManager.sway.config = {
      bars = lib.mkForce [];

      colors = {
        unfocused = {
          border = "#333333";
          childBorder = "#222222";
          background = "#222222";
          text = "#9a9a9a";
          indicator = "#333333";
        };

        focused = {
          border = "#333333";
          childBorder = "#333333";
          background = "#353535";
          text = "#ffffff";
          indicator = "#333333";
        };

        focusedInactive = {
          border = "#333333";
          childBorder = "#9a9a9a";
          background = "#9a9a9a";
          text = "#ffffff";
          indicator = "#333333";
        };
      };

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
