{
  self,
  inputs,
  ...
}: {
  flake.nixosConfigurations.laptop = inputs.nixpkgs.lib.nixosSystem {
    specialArgs = {inherit inputs self;};
    modules = [
      self.modules.nixos.laptopConfiguration
      self.modules.nixos.studio
      self.modules.nixos.steam
      self.modules.nixos.desktop
      self.modules.nixos.throne
      self.modules.nixos.codex
      inputs.home-manager.nixosModules.home-manager
      self.modules.nixos.home-manager
    ];
  };
}
