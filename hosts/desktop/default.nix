{
  self,
  inputs,
  ...
}: {
  flake.nixosConfigurations.PC = inputs.nixpkgs.lib.nixosSystem {
    specialArgs = {inherit inputs self;};
    modules = [
      self.modules.nixos.pcConfiguration
      self.modules.nixos.users
    ];
  };
}
