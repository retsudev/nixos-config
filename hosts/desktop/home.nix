{self, ...}: {
  flake.modules.homeManager.desktop-profile = {
    imports = [
      self.modules.homeManager.common-profile
      self.modules.homeManager.umbriel
      self.modules.homeManager.lazyvim
      self.modules.homeManager.desktop-host-apps
    ];

    services.udiskie.tray = "never";

    home = {
      stateVersion = "26.11";
      sessionVariables = {
        EDITOR = "nvim";
        VISUAL = "nvim";
      };
    };
  };
}
