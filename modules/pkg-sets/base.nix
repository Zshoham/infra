{ self, ... }: {

  flake.nixosModules.base-pkgs = { pkgs, pkgs-unstable, szpkgs, ... }: {
    imports = [ self.nixosModules.packages ];

    programs.neovim = {
      enable = true;
      defaultEditor = true;
    };

    programs.starship = {
      enable = true;
      package = szpkgs.starship;
    };

    environment.systemPackages = (with pkgs; [
      curl
      wget
      openssh
    ]) ++ (with szpkgs; [
      git
      btop
    ]);
  };
}
