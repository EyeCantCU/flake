{ self, inputs, ... }:
{
  # This module defines the final NixOS system configuration.
  flake.nixosConfigurations.gizmo = inputs.nixpkgs.lib.nixosSystem {
    system = "x86_64-linux";
    specialArgs = { inherit inputs; };
    modules = [
      # Hardware specific configuration
      self.nixosModules.gizmo-hardware
      inputs.nixos-hardware.nixosModules.framework-16-7040-amd
      inputs.nvf.nixosModules.default
      inputs.home-manager.nixosModules.home-manager

      # Feature modules imported from the flake itself
      self.nixosModules.nix
      self.nixosModules.boot
      self.nixosModules.locale
      self.nixosModules.networking
      self.nixosModules.printing
      self.nixosModules.docker
      self.nixosModules.virtualisation
      self.nixosModules.plasma
      self.nixosModules.keyboard
      self.nixosModules.sound
      self.nixosModules.steam
      self.nixosModules.neovim
      self.nixosModules.security
      self.nixosModules.auto-upgrade
      self.nixosModules.user-rj
      
      # Host-specific settings
      {
        networking.hostName = "gizmo";
        system.stateVersion = "25.11";
        home-manager.users.rj.home.stateVersion = "25.11";
      }
    ];
  };
}
