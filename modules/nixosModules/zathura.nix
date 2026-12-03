{
  hosts = [
    "pc"
    "laptop"
  ];
  config = { pkgs, self, ... }: {
    environment.systemPackages = [ self.packages.${pkgs.stdenv.hostPlatform.system}.zathura.result ];
    custom.imp.home.cache.directories = [
      ".local/share/zathura"
    ];
  };
}
