{self, ...}: {
  flake.modules.homeManager.common-profile = {pkgs, ...}: {
    imports = [
      self.modules.homeManager.cli-tools
      self.modules.homeManager.desktop-apps
      self.modules.homeManager.workflow-tools
      self.modules.homeManager.fish
      self.modules.homeManager.kitty
      self.modules.homeManager.starship
      self.modules.homeManager.serpantinum
      self.modules.homeManager.zen-browser
      self.modules.homeManager.codex
      self.modules.homeManager.file-transport
    ];

    home = {
      packages = with pkgs; [
        corefonts
        font-awesome
      ];
    };

    fonts.fontconfig.enable = true;
    programs.home-manager.enable = true;
    home.enableNixpkgsReleaseCheck = false;
    services.home-manager.autoExpire = {
      enable = true;
      frequency = "*-*-* 0/3:00:00";
      timestamp = "-72 hours";
    };
  };

  flake.modules.homeManager.retsudev = {pkgs, ...}: {
    imports = [
      self.modules.homeManager.common-profile
      self.modules.homeManager.developer-tools
      self.modules.homeManager.fish-laptop
      self.modules.homeManager.hyprland
      self.modules.homeManager.lazyvim
      self.modules.homeManager.prism-launcher
      self.modules.homeManager.studio-package
    ];

    home = {
      username = "retsudev";
      homeDirectory = "/home/retsudev";
      stateVersion = "26.05";
      packages = [pkgs.aseprite];
      sessionVariables = {
        EDITOR = "nvim";
        VISUAL = "nvim";
      };
    };
  };
}
