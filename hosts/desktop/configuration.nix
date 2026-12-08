{self, ...}: {
  flake.modules.nixos.desktopConfiguration = {
    config,
    lib,
    pkgs,
    ...
  }: {
    networking.hostName = "desktop";
    nixpkgs.hostPlatform = lib.mkDefault "x86_64-linux";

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

    home-manager.users.retsu = {
      imports = [
        self.modules.homeManager.umbriel
        self.modules.homeManager.serpantinum
        self.modules.homeManager.kitty
        self.modules.homeManager.zen-browser
        self.modules.homeManager.codex
      ];

      home.stateVersion = "26.11";
      programs.fish.enable = true;
    };
  };
}
