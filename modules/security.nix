{
  flake.nixosModules.security = { pkgs, ... }: {
    security.tpm2.enable = true;
    environment.systemPackages = with pkgs; [
      tpm2-tools
    ];
  };
}
