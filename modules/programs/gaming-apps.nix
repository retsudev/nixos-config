{...}: {
  flake.modules.nixos.gaming-apps = {pkgs, ...}: {
    # TODO: Try deadlock-mod-manager-cef if WebKitGTK scrolling stutter becomes distracting.
    environment.systemPackages = [pkgs.deadlock-mod-manager];
  };
}
