{ promise, types, ... }:
{
  inputs = {
    mkWrapper.from = { parent }: parent.mkWrapper;
    nixpkgs.from = { parent }: parent.nixpkgs;
  };

  options = {
    configFile = {
      type = types.pathLike;
      description = "";
    };
    environment = {
      type = types.attrs;
      default = { };
      description = "env";
    };
    settings = {
      type = types.attrs;
      default = {
        display = {
          show_time = true;
        };
        theme = {
          border = "#cad3f5";
          text = "#a6da95";
          time = "#8aadf4";
          container = "#24273a";
          title = "#91d7e3";
          greet = "#eed49f";
          prompt = "#c6a0f6";
          input = "#cad3f5";
          action = "#b7bdf8";
          button = "#ed8796";
        };
      };
      description = "settings";
    };

    package = {
      type = types.derivation;
      default = promise ({ inputs }: inputs.nixpkgs.pkgs.tuigreet);
      description = "The tuigreet package to be wrapped.";
    };
  };

  inputs.mkWrapper.options = promise (
    { options, inputs }:
    let
      generator = inputs.nixpkgs.pkgs.formats.toml { };
    in
    {
      inherit (options) package environment;
      symlinks = {
        "$out/tuigreet/config.toml" =
          if options ? configFile then
            options.configFile
          else if options ? settings then
            generator.generate "config.toml" options.settings
          else
            { };
      };
      flags = [
        "--config"
        "$out/tuigreet/config.toml"
      ];
    }
  );

  result = promise ({ results }: results.mkWrapper);

}
