{ self, ... }: {

  flake.nixosModules.dev-pkgs = { pkgs, pkgs-unstable, szpkgs, ... }: {
    imports = [ self.nixosModules.base-pkgs ];

    programs.fish.enable = true;
    programs.zoxide.enable = true;

    environment.systemPackages = (with pkgs; [
      util-linux
      iputils
      inetutils
      rsync
      time
      tzdata
      unzip
      zip
      moreutils
      fish
      jq
      lsd
    ]) ++ (with pkgs-unstable; [
      leaf-markdown-viewer
    ]) ++ (with szpkgs; [
      jujutsu
      zellij
      gdb
    ]);
  };
}
