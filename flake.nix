{
  description = "buglight's home and os config";

  inputs = {
    # NixOS official package source, using the stable branch
    nixpkgs.url = "github:nixos/nixpkgs/nixos-26.05";

    # Unstable nixpkgs for particular cases
    nixpkgs-unstable.url = "github:nixos/nixpkgs/nixos-unstable";

    # Flake-parts modular framework
    flake-parts.url = "github:hercules-ci/flake-parts";

    # Recursively import Nix modules from a directory
    import-tree.url = "github:denful/import-tree";

    # home-manager, used for managing user configuration
    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # A beautiful, minimal desktop shell for Wayland
    noctalia.url = "github:noctalia-dev/noctalia/cachix";
    noctalia-greeter.url = "github:noctalia-dev/noctalia-greeter/cachix";

    # The Uncompromising Nix Code Formatter
    alejandra = {
      url = "github:kamadorueda/alejandra/3.1.0";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    my-nvim-config = {
      url = "github:buglight/my-nvim-config";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # Secure Boot & Measured Boot for NixOS
    lanzaboote = {
      url = "github:nix-community/lanzaboote/v1.2.0";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    disko = {
      url = "github:nix-community/disko/latest";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    nix-flatpak.url = "github:gmodena/nix-flatpak/?ref=latest";

    # File manager for Wayland
    luciole.url = "github:noctalia-dev/luciole/cachix";

    # A postmodern secrets manager for NixOS
    nix-secrets.url = "github:unnamed-systems/nix-secrets";

    # Other non-flake inputs

    powerlevel10k = {
      url = "github:romkatv/powerlevel10k";
      flake = false;
    };

    secrets = {
      url = "ssh://git@github.com/buglight/nixos-secrets.git";
      flake = false;
      type = "git";
    };
  };

  outputs = inputs:
    inputs.flake-parts.lib.mkFlake {inherit inputs;}
    (inputs.import-tree ./modules);
}
