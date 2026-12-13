{
  self,
  inputs,
  ...
}: {
  flake.nixosConfigurations.desktop = inputs.nixpkgs-stable.lib.nixosSystem {
    specialArgs = {inherit inputs self;};
    modules = [
      self.modules.nixos.desktopConfiguration
      self.modules.nixos.studio
      self.modules.nixos.desktopNvidia
      self.modules.nixos.gaming-apps
      self.modules.nixos.serpantinum
      self.modules.nixos.throne
      self.modules.nixos.file-transport
      inputs.home-manager-stable.nixosModules.home-manager
      self.modules.nixos.home-manager
    ];
  };
}
