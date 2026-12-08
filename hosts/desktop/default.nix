{
  self,
  inputs,
  ...
}: {
  flake.nixosConfigurations.desktop = inputs.nixpkgs-stable.lib.nixosSystem {
    specialArgs = {inherit inputs self;};
    modules = [
      self.modules.nixos.desktopConfiguration
      self.modules.nixos.throne
      inputs.home-manager-stable.nixosModules.home-manager
      self.modules.nixos.home-manager
    ];
  };
}
