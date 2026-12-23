{
  inputs,
  lib,
  ...
}: {
  flake.modules.nixos.xdg = {pkgs, ...}: {
    xdg = {
      portal = {
        enable = true;
        extraPortals = [pkgs.xdg-desktop-portal-gtk];
        xdgOpenUsePortal = true;
      };
    };

    # QT applications file dialog workaround
    environment.variables.QT_QPA_PLATFORMTHEME = "xdgdesktopportal";

    home-manager.sharedModules = [inputs.self.modules.homeManager.xdg];
  };

  flake.modules.homeManager.xdg = {osConfig ? null, ...}: {
    xdg = {
      enable = true;

      mimeApps.enable = true;

      portal = {
        enable = true;
        extraPortals = lib.mkIf (osConfig != null) osConfig.xdg.portal.extraPortals;
        xdgOpenUsePortal = true;
      };
    };
  };
}
