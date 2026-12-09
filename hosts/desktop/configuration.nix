{self, ...}: {
  flake.modules.nixos.desktopConfiguration = {
    config,
    lib,
    pkgs,
    ...
  }: {
    imports = [./_hardware-configuration.nix];
    networking.hostName = "desktop";
    time.timeZone = "Europe/Moscow";
    system.stateVersion = "26.11";
    nixpkgs.hostPlatform = lib.mkDefault "x86_64-linux";

    boot.loader.systemd-boot.enable = true;
    boot.loader.efi.canTouchEfiVariables = true;

    zramSwap = {
      enable = true;
      algorithm = "lz4";
    };

    nix.settings.experimental-features = ["nix-command" "flakes"];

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
      "corefonts"
      "discord-phoenix"
      "obsidian"
      "steam"
      "steam-unwrapped"
    ];
  };
}
