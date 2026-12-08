{
  hosts = [
    "pc"
  ];
  config =
    { pkgs, ... }:
    {
      environment.systemPackages = with pkgs; [
        # Launchers
        # lutris
        # heroic
        # PC games
        osu-lazer-bin
        # stepmania
        shadps4-qtlauncher
        # thanks @poacher
        (retroarch.withCores (cores: [
          cores.snes9x
          cores.parallel-n64
          cores.swanstation
          cores.pcsx2
        ]))
      ];
    };
}
