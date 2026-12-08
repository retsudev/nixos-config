{self, ...}: {
  flake.modules.nixos.desktopConfiguration = {
    config,
    lib,
    pkgs,
    ...
  }: {
    networking.hostName = "desktop";
    nixpkgs.hostPlatform = lib.mkDefault "x86_64-linux";

    boot.loader.systemd-boot.enable = true;
    boot.loader.efi.canTouchEfiVariables = true;

    programs.fish.enable = true;
    programs.umbriel.enable = true;

    services.greetd = {
      enable = true;
      settings.default_session.command = "${pkgs.tuigreet}/bin/tuigreet --time --cmd ${config.programs.umbriel.package}/bin/start-umbriel";
    };

    users.users.retsu = {
      isNormalUser = true;
      extraGroups = ["wheel" "video" "audio" "input"] ++ lib.optional config.networking.networkmanager.enable "networkmanager";
      shell = pkgs.fish;
    };

    home-manager.users.retsu = self.modules.homeManager.desktop-profile;

    environment.systemPackages = [pkgs.vim];
    programs.steam.enable = true;
    nixpkgs.config.allowUnfreePackages = [
      "aseprite"
      "corefonts"
      "obsidian"
      "steam"
      "steam-unwrapped"
    ];
  };
}
