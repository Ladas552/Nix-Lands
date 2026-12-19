{
  hosts = [
    "pc"
    "laptop"
  ];
  config =
    { pkgs, ... }:
    {
      environment.shellAliases = {
        play-osu = "env XKB_DEFAULT_LAYOUT=canary,ru obs-gamecapture gamescope -g -f osu!";
        play-osu-drm = "env XKB_DEFAULT_LAYOUT=canary,ru obs-gamecapture gamescope --backend drm -g osu!";
        play-steam = "obs-gamecapture gamescope -e -f steam";
        play-steam-drm = "obs-gamecapture gamescope --backend drm -g -e steam";
      };
      environment.systemPackages = with pkgs; [
        # Emulators
        raze # Build Engine
        vkquake
        mgba
        # punes
        # melonds
        # snes9x-gtk
        # PC games
        prismlauncher
        # arx-libertatis
        openmw
        daggerfall-unity
        # luanti
        # mindustry
        steam-run
        # antimatter-dimensions
        # Utils
        mangohud
        theclicker # autoclicker, 21 for my mouse, but just find the mouse name
      ];
      # persist emulators
      custom.imp.home.directories = [
        "Games"
        ".config/Antimatter Dimensions"
        ".config/StardewValley"
        ".config/retroarch"
        ".config/CapoRhythia"
        ".config/arx"
        ".config/openmw"
        ".config/unity3d"
        ".local/share/Mindustry"
        ".local/share/PrismLauncher"
        ".local/share/Terraria"
        ".local/share/arx"
        ".local/share/godot"
        ".local/share/openmw"
        ".local/share/osu"
        ".local/share/shadPS4"
        ".local/share/umu"
        ".local/share/Celeste"
        ".local/share/Overgrowth"
        ".local/share/SuperMeatBoy"
        ".local/share/HotlineMiami"
        ".local/share/binding of isaac afterbirth+"
        ".local/share/binding of isaac afterbirth+ mods"
        "id1"
        ".vkquake"
        ".config/mgba"
        ".config/puNES"
        ".config/raze"
        ".local/share/puNES"
      ];
    };
}
