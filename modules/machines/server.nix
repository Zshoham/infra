{ self, ... }: {
  flake.nixosModules.server = { pkgs, szpkgs, ... }: {
    imports = [ 
      self.nixosModules.base
      self.nixosModules.tailscale
      self.nixosModules.smart
    ];

    zramSwap = {
      enable = true;
      algorithm = "zstd";
      memoryPercent = 25;
    };

    networking.nftables.enable = true;
    networking.firewall.enable = true;
    services.openssh.enable = true;
  
    services.journald.settings.Journal = {
      SystemMaxUse = "1G";
      MaxRetentionSec = "2week";
    };

    virtualisation.podman.enable = true;
  };
}
