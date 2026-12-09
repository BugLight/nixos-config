{
  flake.modules.homeManager.protonmail-bridge = {pkgs, ...}: {
    home.packages = with pkgs; [protonmail-bridge-gui protonmail-bridge];

    systemd.user.services.protonmail-bridge = {
        Unit = {
          Description = "Proton Mail Bridge: connects email client to proton mail";
          After = "graphical-session.target";
        };

        Service = {
          Type = "exec";
          ExecStart = "${pkgs.protonmail-bridge-gui}/bin/protonmail-bridge-gui --no-window";
        };

        Install = {
          WantedBy = ["graphical-session.target"];
        };
    };
  };
}
