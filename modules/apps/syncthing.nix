{inputs, ...}: {
  flake.modules.homeManager.syncthing = {
    config,
    hostname ? null,
    lib,
    ...
  }: {
    config = lib.mkMerge [
      {
        services.syncthing = {
          enable = true;
          tray.enable = true;

          settings = {
            devices = {
              ada.id = "AT5AGEH-K65HVVT-FCWLSPH-FXSAWSP-IF2LEDR-57JKJWF-QQOSRVB-QKWMDAV";
              liskov.id = "AICD75N-IHWKVEE-WRPL3UC-DQMWJ7H-3L2XJH6-K2EUIET-CRYF6EH-IA4C6QU";
              phone.id = "WJ2LG5Y-ARJUP2A-ONWVZ7M-FJPIISY-V33LM2A-QJX2HKX-24MQJ6G-ZNGM5AB";
            };
            options = {
              urAccepted = -1; # decline usage reporting
              localAnnounceEnabled = true;
              relaysEnabled = true;
            };
          };
        };

        systemd.user.services.syncthing.Unit = {
          After = ["sops-nix.service"];
          Requires = ["sops-nix.service"];
        };

        assertions = [
          {
            assertion =
              hostname
              != null
              || (config.services.syncthing.cert != null && config.services.syncthing.key != null);
            message = ''
              services.syncthing.cert and services.syncthing.key must be set when hostname is not available
            '';
          }
        ];
      }
      (lib.mkIf (hostname != null) {
        sops.secrets.syncthing_cert = {
          sopsFile = "${inputs.self}/secrets/${hostname}/syncthing.cert.pem";
          format = "binary";
        };

        sops.secrets.syncthing_key = {
          sopsFile = "${inputs.self}/secrets/${hostname}/syncthing.key.pem";
          format = "binary";
        };

        services.syncthing = {
          key = lib.mkDefault config.sops.secrets.syncthing_key.path;
          cert = lib.mkDefault config.sops.secrets.syncthing_cert.path;
        };
      })
    ];
  };
}
