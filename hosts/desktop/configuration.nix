{self, ...}: {
  flake.modules.nixos.desktopConfiguration = {
    config,
    inputs,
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
    programs.umbriel = let
      packages = inputs.umbriel.packages.${pkgs.stdenv.hostPlatform.system};
    in {
      enable = true;
      package = packages.default;
      portalPackage = packages.xdg-desktop-portal-umbriel;
    };

    services.greetd = let
      umbrielSession = "${config.programs.umbriel.package}/bin/start-umbriel";
    in {
      enable = true;
      settings = {
        initial_session = {
          command = umbrielSession;
          user = "retsu";
        };
        default_session.command = "${pkgs.tuigreet}/bin/tuigreet --time --cmd ${umbrielSession}";
      };
    };

    users.users.retsu = {
      isNormalUser = true;
      extraGroups = ["wheel" "video" "audio" "input"] ++ lib.optional config.networking.networkmanager.enable "networkmanager";
      shell = pkgs.fish;
    };

    home-manager.users.retsu = self.modules.homeManager.desktop-profile;

    programs.steam.enable = true;
    nixpkgs.config.allowUnfreePackages = [
      "aseprite"
      "corefonts"
      "steam"
      "steam-unwrapped"
    ];
  };
}
