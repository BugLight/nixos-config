{
  inputs,
  lib,
  ...
}: let
  storage = "${inputs.secrets}/secrets";
  mkSecretsConfig = {
    hostname,
    pkgs,
    ...
  }: {
    inherit storage;

    enable = true;
    extraPackages = with pkgs; [
      age-plugin-tpm
      age-plugin-yubikey
    ];
    identityPaths = [
      "/run/tpm-identity.txt"
    ];
    recipientAliases = {
      liskov = "age1tpm1qv5evqn8urq20krm580ddc3vmwmhqrhq476eyymnympau09fu8ug7se342q";
      all = [
        "liskov"
      ];
    };
    defaultRecipients = ["all"];
  };
in {
  flake.modules.nixos.secrets = args @ {
    hostname,
    pkgs,
    ...
  }: let
    tpmIdentity = "${storage}/${hostname}/tpm-identity.txt";
  in {
    imports = [
      inputs.nix-secrets.nixosModules.default
    ];

    security.nix-secrets = mkSecretsConfig args;

    system.activationScripts = lib.mkIf (lib.pathExists tpmIdentity) {
      setupAgeIdentity =
        lib.stringAfter
        ["specialfs"]
        ''
          ${pkgs.coreutils}/bin/install \
            -m 0444 \
            ${tpmIdentity} \
            /run/tpm-identity.txt
        '';

      nixSecretsActivate.deps = ["setupAgeIdentity"];
    };
  };

  flake.modules.homeManager.secrets = args @ {
    hostname,
    pkgs,
    ...
  }: {
    imports = [
      inputs.nix-secrets.homeManagerModules.default
    ];

    security.nix-secrets = mkSecretsConfig args;
  };
}
