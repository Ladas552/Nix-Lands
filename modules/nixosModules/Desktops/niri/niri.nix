{
  hosts = [
    "pc"
    "laptop"
    "iso"
  ];
  config =
    {
      pkgs,
      self,
      ...
    }:
    {
      programs.niri = {
        enable = true;
        package = self.packages.${pkgs.stdenv.hostPlatform.system}.niri.result;
        useNautilus = false;
      };
      environment.systemPackages = with pkgs; [
        self.packages.${pkgs.stdenv.hostPlatform.system}.fuzzel.result
        brightnessctl
        wl-clipboard
        xwayland-satellite
        vellum
      ];
      environment.variables = {
        DISPLAY = ":0";
        NIXOS_OZONE_WL = "1";
        ELECTRON_LAUNCH_FLAGS = "--enable-wayland-ime --wayland-text-input-version=3 --enable-features=WaylandLinuxDrmSyncobj";
      };
    };
}
