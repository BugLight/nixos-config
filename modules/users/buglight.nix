{inputs, ...}: {
  flake.modules.nixos.buglight = {pkgs, ...}: {
    imports = [
      inputs.self.modules.nixos.zsh
    ];

    users.users.buglight = {
      isNormalUser = true;
      extraGroups = ["networkmanager" "wheel" "video" "tss"];
      shell = pkgs.zsh;
    };
  };

  buglight.homeManager.configurations.buglight = {config, ...}: {
    imports = with inputs.self.modules.homeManager; [
      cli
      firefox
      flatpak
      ghostty
      keepassxc
      neovim
      nix-garbage-collection
      noctalia
      openpgp
      sops
      telegram
      tmux
      zoom
      zsh
    ];

    # Flatpak
    services.flatpak.packages = ["app.xmcl.voxelum"];

    # OpenPGP keys
    sops.secrets.pgp_buglight.mode = "0400";
    buglight.openpgp.keys = [
      config.sops.secrets.pgp_buglight.path
    ];

    # Git config
    programs.git.settings.user = {
      name = "Dani Zhukov";
      email = "dmzhukov@outlook.com";
      signing = {
        key = "9AE76E7B05AD45F5";
        signByDefault = true;
      };
    };
  };
}
