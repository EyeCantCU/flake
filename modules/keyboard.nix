{
  flake.nixosModules.keyboard = { pkgs, ... }: {
    services.xserver.xkb.layout = "us";
    console.useXkbConfig = true;
    hardware.keyboard.qmk.enable = true;
    environment.systemPackages = with pkgs; [
      qmk
      via
    ];
    services.udev.packages = [ pkgs.via ];
  };
}
