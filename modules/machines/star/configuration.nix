{ self, ... }: {


  flake.nixosModules.star = { pkgs, ... }: {
    imports = [
      self.nixosModules.starHardware
      self.nixosModules.server
    ];

    networking.hostName = "star";
    time.timeZone = "Asia/Jerusalem";

    services.fwupd.enable = true;

    system.stateVersion = "26.05";
  };
}

