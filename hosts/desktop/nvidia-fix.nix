{...}: {
  flake.modules.nixos.desktopNvidia = {lib, ...}: {
    nixpkgs.config.allowUnfreePredicate = pkg:
      builtins.elem (lib.getName pkg) [
        "nvidia-x11"
        "nvidia-kernel-modules"
        "nvidia-settings"
      ];

    services.xserver.videoDrivers = ["nvidia"];

    hardware.graphics = {
      enable = true;
      enable32Bit = true;
    };

    hardware.nvidia = {
      # The GTX 980 is Maxwell. The 580 series is its final driver branch.
      branch = "legacy_580";
      open = false;
      gsp.enable = false;
      modesetting.enable = true;
    };
  };
}
