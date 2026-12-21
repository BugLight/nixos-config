{inputs, ...}: {
  flake.modules.nixos.noctalia-greeter = {
    imports = [inputs.noctalia-greeter.nixosModules.default];

    services.displayManager.noctalia-greeter = {
      enable = true;
      settings.appearence.hide_logo = true;
    };

    security.pam.services.login.fprintAuth = false;
  };
}
