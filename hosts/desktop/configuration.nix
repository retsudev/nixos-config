{...}: {
  flake.modules.nixos.pcConfiguration = {
    config,
    lib,
    pkgs,
    ...
  }: {
    networking.hostName = "desktop";
    nixpkgs.hostPlatform = lib.mkDefault "x86_64-linux";

    programs.fish.enable = true;

    users.users.retsu = {
      isNormalUser = true;
      extraGroups = ["wheel" "video" "audio" "input"] ++ lib.optional config.networking.networkmanager.enable "networkmanager";
      shell = pkgs.fish;
    };
  };
}
