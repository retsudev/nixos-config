{...}: {
  flake.modules.nixos.gaming-apps = {pkgs, ...}: {
    programs.gamemode.enable = true;

    environment.systemPackages = [pkgs.deadlock-mod-manager-cef];
  };
}
