{
  hosts = [ "laptop" ];
  config = { pkgs, lib, ... }: {
    services.greetd = {
      enable = true;
      settings = {
        default_session = {
          user = "ladas552";
          command = lib.getExe' pkgs.tuigreet "tuigreet";
        };
      };
    };
  };
}
