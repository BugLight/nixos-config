{
  flake.modules.homeManager.protonmail-bridge = {pkgs, ...}: {
    home.packages = with pkgs; [protonmail-bridge-gui protonmail-bridge];

    systemd.user.services.protonmail-bridge = {
      Unit = {
        Description = "Proton Mail Bridge: connects email client to proton mailbox";
        After = "graphical-session.target";
        Requires = "keepassxc-unlocked.service";
      };

      Service = {
        Type = "exec";
        ExecStart = "${pkgs.protonmail-bridge-gui}/bin/protonmail-bridge-gui --no-window";
        Restart = "on-failure";
      };

      Install = {
        WantedBy = ["graphical-session.target"];
      };
    };
  };
}
