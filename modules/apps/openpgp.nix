{
  flake.modules.homeManager.openpgp = {
    config,
    lib,
    pkgs,
    ...
  }: {
    options.buglight.openpgp.keys = lib.mkOption {
      description = "Private PGP keys to be imported";
      type = with lib.types; listOf path;
    };

    config = {
      systemd.user.services.importPgpKeys = {
        Unit = {
          Description = "Import user PGP private keys decrypted by nix-secrets";
          After = ["nix-secrets-activate.service"];
          Requires = ["gpg-agent.service" "nix-secrets-activate.service"];
        };

        Service = {
          Type = "oneshot";
          RemainAfterExit = true;

          ExecStart = let
            importKey = path: ''
              ${pkgs.gnupg}/bin/gpg --batch --import ${path}
            '';
            importKeys = lib.concatStringsSep "\n" (lib.map importKey config.buglight.openpgp.keys);
          in
            pkgs.writeShellScript "importPgpKeys" ''
              export GNUPGHOME="$HOME/.gnupg"
              mkdir -p -m 700 "$GNUPGHOME"

              ${importKeys}
            '';
        };

        Install = {
          WantedBy = ["default.target"];
        };
      };

      home.packages = [pkgs.pinentry-tty];

      services.gpg-agent = {
        enable = true;
        pinentry.package = pkgs.pinentry-tty;
      };

      programs.gpg = {
        enable = true;
      };
    };
  };
}
