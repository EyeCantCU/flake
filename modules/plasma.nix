{
  flake.nixosModules.plasma = { ... }: {
    services.displayManager.plasma-login-manager.enable = true;
    services.desktopManager.plasma6.enable = true;
    #services.xserver.xkb.layout = "us";
    #i18n.consoleUseXkbConfig = true;
    environment.sessionVariables.NIXOS_OZONE_WL = "1";
  };
}
