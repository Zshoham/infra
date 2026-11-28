{ self, inputs, ... }: {

  flake.nixosConfigurations.star = inputs.nixpkgs.lib.nixosSystem {
    modules = [ self.nixosModules.star ];
  };
}
