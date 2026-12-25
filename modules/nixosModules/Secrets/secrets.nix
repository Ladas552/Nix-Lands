{
  config =
    {
      meta,
      pkgs,
      lib,
      inputs,
      ...
    }:
    {
      imports = [
        inputs.secrets.nixosModules.default
        (lib.mkAliasOptionModule [ "secrets" ] [ "security" "nix-secrets" "secrets" ])
      ];
      environment.systemPackages = [
        inputs.secrets.packages.${pkgs.stdenv.hostPlatform.system}.nix-secrets
      ];
      security.nix-secrets = {
        enable = true;
        extraPackages = [ pkgs.age ];
        storage = ../../../secrets;
        storagePath = "${meta.configPath}/secrets"; # for nix-secrets cli to work
        identityPaths = [
          # your generated age keys or ssh keys
          "/persist/home/${meta.user}/.config/age/${meta.hostname}.key"
        ];
        recipientAliases = import ./_public-keys.nix;
        defaultRecipients = [
          "NixOSu"
          "NixPort"
          "NixBox"
          "NixWool"
          "NixwsL"
          "NixIso"
          "NixTest"
        ];
      };

      secrets."host_pwd".neededForUsers = true;

      # persist for Impermanence
      custom.imp.home.directories = [ ".config/age/" ];
    };
}
