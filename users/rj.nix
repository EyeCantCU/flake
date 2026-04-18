{ inputs, ... }: {
  flake.nixosModules.user-rj = { config, pkgs, lib, ... }:
    {
      users.users.rj = {
        isNormalUser = true;
        description = "RJ";
        extraGroups = [ "docker" "libvirtd" "networkmanager" "wheel" ];
        packages = with pkgs; [
          android-tools
          brave
	  distrobox
          gcc
	  gemini-cli
	  gitsign
	  go
	  gnumake
	  opencode
	  zed-editor
        ];
      };

      home-manager = {
        useGlobalPkgs = true;
        useUserPackages = true;
        backupFileExtension = "backup";
        sharedModules = [
          inputs.plasma-manager.homeModules.plasma-manager
        ];
        users.rj = {
          programs.gh = {
            enable = true;
            settings = {
              git_protocol = "https";
            };
            gitCredentialHelper.enable = true;
          };
          programs.git = {
            enable = true;
            lfs.enable = true;
            signing = {
              signByDefault = true;
              format = "x509";
              signer = "${pkgs.gitsign}/bin/gitsign";
            };
            settings = {
              user = {
                name = "RJ Trujillo";
                email = "eyecantcu@pm.me";
              };
              alias = {
                co = "checkout";
                st = "status";
                br = "branch";
                ci = "commit";
              };
              init.defaultBranch = "main";
              push.autoSetupRemote = true;
            };
          };
          home.sessionPath = [ "$HOME/go/bin" ];
          programs.plasma = {
            enable = true;
            workspace.lookAndFeel = "org.kde.breezedark.desktop";
            configFile.dolphinrc.General.ShowHiddenFiles = true;
          };
        };
        extraSpecialArgs = { inherit inputs; };
      };
    };
}
