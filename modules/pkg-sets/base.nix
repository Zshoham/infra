{ self, ... }: {

  flake.nixosModules.base-pkgs = { pkgs, pkgs-unstable, szpkgs, ... }: {
    key = "shohamza/base-pkgs";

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
      fd
      ripgrep
    ]) ++ (with szpkgs; [
      git
      btop
    ]);
  };
}
