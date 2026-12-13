{...}: {
  flake.modules.nixos.studio = {...}: {
    nixpkgs.config.allowUnfreePackages = ["aseprite"];
    hardware.opentabletdriver.enable = true;
    hardware.uinput.enable = true;
    boot.kernelModules = ["uinput"];
  };

  flake.modules.homeManager.studio-package = {pkgs, ...}: {
    home.packages = with pkgs; [aseprite krita];
  };
}
