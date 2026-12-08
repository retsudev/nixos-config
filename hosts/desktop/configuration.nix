{...}: {
  flake.modules.nixos.pcConfiguration = {lib, ...}: {
    networking.hostName = "desktop";
    nixpkgs.hostPlatform = lib.mkDefault "x86_64-linux";
  };
}
