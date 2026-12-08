{inputs, ...}: {
  flake.modules.nixos.home-manager = {
    home-manager = {
      useGlobalPkgs = true;
      useUserPackages = true;
      backupFileExtension = "hm-backup-previous";
      extraSpecialArgs = {
        inherit inputs;
      };
    };
  };
}
