{self, ...}: {
  flake.modules.homeManager.laptop-host-apps = {pkgs, ...}: {
    imports = [
      self.modules.homeManager.prism-launcher
      self.modules.homeManager.studio-package
    ];

    home.packages = with pkgs; [
      aseprite
      obsidian
      wordcraft
    ];
  };
}
