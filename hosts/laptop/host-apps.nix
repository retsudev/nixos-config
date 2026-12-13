{self, ...}: {
  flake.modules.homeManager.laptop-host-apps = {pkgs, ...}: {
    imports = [
      self.modules.homeManager.prism-launcher
    ];

    home.packages = with pkgs; [
      obsidian
      wordcraft
    ];
  };
}
