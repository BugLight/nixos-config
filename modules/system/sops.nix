{inputs, ...}: let
  mkSopsConfig = pkgs: {
    defaultSopsFile = ../../secrets/secrets.yaml;
    age = {
      keyFile = "/run/age-identity.txt";
      plugins = [pkgs.age-plugin-tpm];
    };
  };
in {
  flake.modules.nixos.sops = {
    hostname,
    lib,
    pkgs,
    ...
  }: {
    imports = [
      inputs.sops-nix.nixosModules.sops
    ];

    system.activationScripts = {
      setupAgeIdentity =
        lib.stringAfter
        ["specialfs"]
        ''
          ${pkgs.coreutils}/bin/install \
            -m 0444 \
            ${../../secrets}/${hostname}/age-identity.txt \
            /run/age-identity.txt
        '';

      setupSecrets.deps = ["setupAgeIdentity"];
    };

    sops = mkSopsConfig pkgs;
  };

  flake.modules.homeManager.sops = {pkgs, ...}: {
    imports = [
      inputs.sops-nix.homeModules.sops
    ];

    sops = mkSopsConfig pkgs;
  };
}
