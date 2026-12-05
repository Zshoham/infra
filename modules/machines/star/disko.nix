{ ... }: {
  flake.diskoConfigurations.star = {
    disko.devices.disk.nvme = {
      type = "disk";
      device = "/dev/disk/by-id/nvme-HYV512X3_PRO__298E0E080E";
      content = {
        type = "gpt";
        partitions = {
          var = {
            size = "256G";
            content = {
              type = "filesystem";
              format = "ext4";
              mountpoint = "/var";
            };
          };
          home = {
            size = "100G";
            content = {
              type = "filesystem";
              format = "ext4";
              mountpoint = "/home";
            };
          };
          l2arc = {
            size = "100%";
            type = "BF01"; 
          };
        };
      };
    };
  };
}
