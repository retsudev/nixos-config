{...}: {
  flake.modules.homeManager.desktop-host-apps = {pkgs, ...}: {
    # TODO: Identify the XP-Pen Deco by USB ID, check OpenTabletDriver support,
    # and test pen pressure, buttons, and display mapping in Krita.
    home.packages = with pkgs; [
      aseprite
      krita
      (callPackage ./_helium.nix {})
    ];
  };
}
