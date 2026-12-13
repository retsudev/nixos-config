{self, ...}: {
  flake.modules.homeManager.desktop-host-apps = {pkgs, ...}: {
    imports = [self.modules.homeManager.studio-package];

    # TODO: Identify the XP-Pen Deco by USB ID, check OpenTabletDriver support,
    # and test pen pressure, buttons, and display mapping.
    home.packages = with pkgs; [
      (callPackage ./_helium.nix {})
    ];
  };
}
