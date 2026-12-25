{
  config =
    { config, ... }:
    {
      users.users.ladas552 = {
        isNormalUser = true;
        description = "Ladas552";
        extraGroups = [
          "networkmanager"
          "wheel"
        ];
        initialPassword = "pass";
        hashedPasswordFile = config.secrets."host_pwd".path;
        openssh.authorizedKeys.keys = import ./_public-keys.nix;
      };
      nix.settings.trusted-users = [ "ladas552" ];
    };
}
