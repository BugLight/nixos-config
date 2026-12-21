{inputs, ...}: {
  flake.modules.nixos.mango = {
    programs.mango.enable = true;
    home-manager.sharedModules = [inputs.self.modules.homeManager.mango];
  };

  flake.modules.homeManager.mango = {config, ...}: {
    wayland.windowManager.mango = {
      enable = true;
      settings = {
        blur = 1;
        blur_optimized = 1;
        blur_params = {
          radius = 5;
          num_passes = 2;
        };
        border_radius = 6;
        focused_opacity = 1.0;

        bind = [
          "SUPER,Return,spawn,${config.terminal.package.meta.mainProgram}"
          "SUPER,R,setkeymode,resize" # Enter resize mode
        ];

        key_mode = {
          resize = {
            bind = [
              "NONE,Left,resizewin,-10,0"
              "NONE,Right,resizewin,10,0"
              "NONE,Up,resizewin,0,10"
              "NONE,Down,resizewin,0,-10"
              "NONE,Escape,setkeymode,default"
            ];
          };
        };
      };
    };
  };
}
