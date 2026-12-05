{ self, inputs, ... }: {


  flake.nixosModules.star = { pkgs, ... }: {
    imports = [
      inputs.disko.nixosModules.disko
      self.nixosModules.starHardware
      self.diskoConfigurations.star
      self.nixosModules.server
    ];

    networking.hostName = "star";
    time.timeZone = "Asia/Jerusalem";

    services.fwupd.enable = true;

    system.stateVersion = "26.05";
  };
}

