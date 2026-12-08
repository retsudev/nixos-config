{self, ...}: {
  flake.modules.homeManager.desktop-profile = {
    imports = [
      self.modules.homeManager.common-profile
      self.modules.homeManager.umbriel
    ];

    home = {
      stateVersion = "26.11";
      sessionVariables = {
        EDITOR = "vim";
        VISUAL = "vim";
      };
    };
  };
}
