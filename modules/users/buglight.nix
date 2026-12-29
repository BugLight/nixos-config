{inputs, ...}: let
  realName = "Dani Zhukov";
in {
  flake.modules.nixos.buglight = {pkgs, ...}: {
    imports = [
      inputs.self.modules.nixos.zsh
    ];

    users.users.buglight = {
      isNormalUser = true;
      extraGroups = ["networkmanager" "wheel" "video" "tss"];
      shell = pkgs.zsh;
    };

    # Allow syncthing ports
    networking.firewall.allowedTCPPorts = [22000];
    networking.firewall.allowedUDPPorts = [22000];
  };

  buglight.homeManager.configurations.buglight = {
    config,
    pkgs,
    ...
  }: {
    imports = with inputs.self.modules.homeManager; [
      cli
      firefox
      flatpak
      ghostty
      keepassxc
      libreoffice
      luciole
      neovim
      nix-garbage-collection
      noctalia
      opencode
      openpgp
      protonmail-bridge
      secrets
      syncthing
      telegram
      thunderbird
      tmux
      zoom
      zsh
    ];

    # User packages
    home.packages = with pkgs; [
      aseprite
    ];

    # Flatpak
    services.flatpak.packages = ["app.xmcl.voxelum"];

    # OpenPGP keys
    security.nix-secrets.secrets."buglight.pgp".mode = "0400";
    buglight.openpgp.keys = [
      config.security.nix-secrets.secrets."buglight.pgp".path
    ];

    # Git config
    programs.git.settings.user = {
      name = realName;
      email = "dmzhukov@outlook.com";
      signing = {
        key = "9AE76E7B05AD45F5";
        signByDefault = true;
      };
    };

    accounts.email.accounts = {
      "dmzhukov@outlook.com" = {
        inherit realName;

        address = "dmzhukov@outlook.com";
        flavor = "outlook.office365.com";
        primary = true;
        userName = "dmzhukov@outlook.com";

        thunderbird = {
          enable = true;
          settings = id: {
            "mail.server.server_${id}.authMethod" = 10;
            "mail.smtpserver.smtp_${id}.authMethod" = 10;
          };
        };
      };

      "zhdani@buglight.me" = {
        inherit realName;

        address = "zhdani@buglight.me";
        userName = "zhdani@buglight.me";

        imap = {
          host = "127.0.0.1";
          port = 1143;
          tls = {
            enable = true;
            useStartTls = true;
          };
        };

        smtp = {
          host = "127.0.0.1";
          port = 1025;
          tls = {
            enable = true;
            useStartTls = true;
          };
        };

        thunderbird.enable = true;
      };
    };

    services.syncthing.settings.folders = {
      passwords = {
        path = "${config.home.homeDirectory}/Passwords";
        devices = ["phone" "ada"];
      };
    };
  };
}
