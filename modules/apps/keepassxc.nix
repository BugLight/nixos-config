{
  flake.modules.homeManager.keepassxc = {config, ...}: {
    programs.keepassxc = {
      enable = true;
      settings = {
        Browser = {
          Enabled = true;
          UpdateBinaryPath = false;
          SearchInAllDatabases = true;
        };

        FdoSecrets = {
          Enabled = true; # Enable Secret Service Integration
          ConfirmAccessItem = false;
        };

        GUI = {
          CheckForUpdates = false;
          CompactMode = true;
          HideMenubar = true;
          ShowTrayIcon = true;
        };

        Security = {
          ClearClipboardTimeout = 15;
          LockDatabaseIdle = false;
        };
      };
    };

    systemd.user.services = {
      keepassxc = {
        Unit = {
          Description = "Keepassxc secret service";
          After = "graphical-session.target";
        };

        Service = {
          Type = "dbus";
          BusName = "org.freedesktop.secrets";
          ExecStart = ''|${config.programs.keepassxc.package}/bin/keepassxc \
            ${config.home.homeDirectory}/Passwords/Passwords.kdbx
          '';
          Restart = "always";
        };

        Install = {
          WantedBy = ["graphical-session.target"];
        };
      };

      keepassxc-unlocked = {
        Unit = {
          Description = "Keepassxc database unlocked";
          After = "keepassxc.service";
          Requires = "keepassxc.service";
        };

        Service = {
          Type = "oneshot";
          ExecStart = ''|until busctl --user get-property \
            org.freedesktop.secrets \
            /org/freedesktop/secrets/aliases/default \
            org.freedesktop.Secret.Collection \
            Locked | grep -q false; do sleep 5; done
          '';
          RemainAfterExit = true;
        };
      };
    };

    programs.firefox = {
      policies = {
        ExtensionSettings = {
          # KeePassXC-Browser
          "keepassxc-browser@keepassxc.org" = {
            install_url = "https://addons.mozilla.org/firefox/downloads/latest/keepassxc-browser/latest.xpi";
            installation_mode = "force_installed";
            updates_disabled = "false";
            private_browsing = "true";
          };
        };

        "3rdparty".Extensions = {
          # https://github.com/keepassxreboot/keepassxc-browser/blob/develop/keepassxc-browser/background/page.js
          "keepassxc-browser@keepassxc.org".settings = {
            "passkeys" = true;
          };
        };
      };
    };

    wayland.windowManager.sway.config.window.commands = [
      {
        criteria.app_id = "org.keepassxc.KeePassXC";
        command = ''
          floating enable, \
          resize set 900 600, \
          move position center, \
          move scratchpad, \
          scratchpad show
        '';
      }
    ];
  };
}
