{
  flake.nixosModules.auto-upgrade = { ... }: {
    system.autoUpgrade = {
      enable = true;
      flake = "/home/rj/Code/flake";
      dates = "daily";
      allowReboot = false;
    };
  };
}
