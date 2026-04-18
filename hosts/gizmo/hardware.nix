{
  flake.nixosModules.gizmo-hardware = { config, lib, pkgs, modulesPath, ... }: {
    imports =
      [ (modulesPath + "/installer/scan/not-detected.nix")
      ];

    boot.initrd.availableKernelModules = [ "nvme" "xhci_pci" "thunderbolt" "usbhid" "usb_storage" "sd_mod" "tpm_crb" ];
    boot.initrd.kernelModules = [ ];
    boot.kernelModules = [ "kvm-amd" ];
    boot.extraModulePackages = [ ];

    fileSystems."/" =
      { device = "/dev/mapper/luks-68e2af9b-b7fc-4679-a437-9077d04fbe8b";
        fsType = "ext4";
      };

    boot.initrd.luks.devices."luks-68e2af9b-b7fc-4679-a437-9077d04fbe8b" = {
      device = "/dev/disk/by-uuid/68e2af9b-b7fc-4679-a437-9077d04fbe8b";
      crypttabExtraOpts = [ "tpm2-device=auto" ];
    };

    fileSystems."/boot" =
      { device = "/dev/disk/by-uuid/3F34-3EE0";
        fsType = "vfat";
        options = [ "fmask=0077" "dmask=0077" ];
      };

    swapDevices =
      [ { device = "/dev/mapper/luks-2dc8b386-531d-49b8-9621-513b1c9d14da"; }
      ];

    boot.initrd.luks.devices."luks-2dc8b386-531d-49b8-9621-513b1c9d14da" = {
      device = "/dev/disk/by-uuid/2dc8b386-531d-49b8-9621-513b1c9d14da";
      crypttabExtraOpts = [ "tpm2-device=auto" ];
    };

    nixpkgs.hostPlatform = lib.mkDefault "x86_64-linux";
    hardware.cpu.amd.updateMicrocode = lib.mkDefault config.hardware.enableRedistributableFirmware;
  };
}
