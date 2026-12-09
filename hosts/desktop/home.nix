{inputs, self, ...}: {
  flake.modules.homeManager.desktop-profile = {
    imports = [
      self.modules.homeManager.common-profile
      self.modules.homeManager.umbriel
      inputs.nixcord.homeModules.nixcord
    ];

    programs.nixcord = {
      enable = true;
      discord.enable = false;
      discord.phoenix.enable = true;
      discord.phoenix.sunbird.enable = true;
    };

    home = {
      stateVersion = "26.11";
      sessionVariables = {
        EDITOR = "vim";
        VISUAL = "vim";
      };
    };
  };
}
