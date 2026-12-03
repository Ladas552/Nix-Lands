{
  config =
    {
      pkgs,
      config,
      meta,
      self,
      ...
    }:
    {
      programs.fish = {
        enable = true;
        package = self.packages.${pkgs.stdenv.hostPlatform.system}.fish.result;
        shellAbbrs = config.environment.shellAliases;
      };
      environment = {
        systemPackages = with pkgs; [
          bat
          eza
          zoxide
          fzf
          bat
          btop
          fd
          ripgrep
          wiki-tui
          duf
          unimatrix
          wgetpaste
          bonk
          ripdrag
          self.packages.${pkgs.stdenv.hostPlatform.system}.broot.result
          self.packages.${pkgs.stdenv.hostPlatform.system}.gcp
          self.packages.${pkgs.stdenv.hostPlatform.system}.eval
        ];
        shellAliases = {
          # Better app names
          v = "nvim ./";
          # h = "hx";
          cd = "z";
          wiki = "wiki-tui";
          df = "duf";
          copypaste = "wgetpaste";
          cmatrix = "unimatrix -f -s 95";
          ls = "eza";
          # fastfetch = "fastfetch | ${lib.getExe pkgs.lolcat}";
          # Nix mantainense
          clean = "nh clean all";
          yy = "nh os switch ${meta.configPath}";
          yyy = "nh os boot ${meta.configPath}";
          en = "cd ${meta.configPath} && nvim ./";
          eh = "cd ${meta.configPath} && nvim ./";
          # eh = "hx ${meta.configPath}";
          # en = "hx ${meta.configPath}";
          n = "ssh-add ~/.ssh/NixToks";
          # Git
          g = "git";
          gal = "git add ./*";
          gcm = "git commit -m";
          gpr = "git pull --rebase";
          gpu = "git push";
          # Neorg
          j = ''nvim -c "Neorg journal today"'';
          note = ''nvim -c "Neorg index"'';
          # directories
          mc = "br";
          mcv = "br ~/Videos";
          mcm = "br ~/Music";
          mcc = "br ~/.config/";
          mcp = "br ~/Pictures";
          # systemctl
          reboot = "systemctl reboot";
          poweroff = "systemctl poweroff";
          # ssh
          wool = ''kitten ssh 100.90.144.20 -p 2222 -t "fish"'';
          box = ''kitten ssh 100.107.219.63 -t "fish"'';
          # I am indiciseve man
          coin = "shuf -n1 -e heads tails";
        };
        variables = {
          SHELL = "fish";
        };
      };

      custom.imp.home.cache = {
        files = [ ".bash_history" ];
        directories = [
          ".local/share/zoxide"
          ".local/share/fish"
        ];
      };
    };
}
