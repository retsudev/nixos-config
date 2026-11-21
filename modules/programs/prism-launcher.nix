{...}: {
  flake.modules.homeManager.prism-launcher = {pkgs, ...}: {
    home.packages = [pkgs.prismlauncher];
  };
}
