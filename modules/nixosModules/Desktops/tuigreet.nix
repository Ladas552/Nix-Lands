{
  hosts = [ "laptop" ];
  config =
    {
      pkgs,
      lib,
      self,
      ...
    }:
    {
      services.greetd = {
        enable = true;
        settings = {
          default_session = {
            user = "ladas552";
            command = lib.getExe self.packages.${pkgs.stdenv.hostPlatform.system}.tuigreet.result;
          };
        };
      };
      # persist for Impermanence
      system.nixos-core.persistence.stores."/cache".directories = [
        {
          target = "/var/cache/tuigreet";
          owner = "greeter";
          group = "greeter";
          mode = "0755";
        }
      ];
    };
}
