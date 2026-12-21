{
  inputs,
  lib,
  ...
}: {
  flake.modules.homeManager.noctalia-mango = {
    wayland.windowManager.mango = {
      autostart_sh = ''
        noctalia
      '';

      settings = {
        # https://docs.noctalia.dev/noctalia/compositor-settings/mango/?section=layer-animations#layer-animations
        layer_animations = lib.mkForce 0;

        bind = [
          "SUPER,D,spawn,noctalia msg panel-toggle launcher"
          "NONE,XF86MonBrightnessUp,spawn,noctalia msg brightness-up"
          "NONE,XF86MonBrightnessDown,spawn,noctalia msg brightness-down"
          "NONE,XF86AudioRaiseVolume,spawn,noctalia msg volume-up"
          "NONE,XF86AudioLowerVolume,spawn,noctalia msg volume-down"
          "NONE,XF86AudioMute,spawn,noctalia msg volume-mute"
          "NONE,XF86AudioMicMute,spawn,noctalia msg mic-mute"
          # "Ctrl+Shift+3" = "exec noctalia msg screenshot-fullscreen"
          # "Ctrl+Shift+4" = "exec noctalia msg screenshot-region"
          # "Ctrl+Shift+l" = "exec noctalia msg session lock"
        ];
      };
    };
  };
}
