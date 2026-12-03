# bootstrap adios modules
{
  pkgs,
  adios,
  adios-wrappers,
  inputs,
}:
let
  root.modules = adios.lib.inject [
    { nixpkgs.options.pkgs.default = pkgs; }
    { tack.options.tack.default = inputs; }
    (adios-wrappers // { thunderbird = adios-wrappers.firefox; })
    # https://github.com/llakala/adios-wrappers/blob/main/docs/guide.md#what-is-adioslibimportmodules
    (adios.lib.importModules { directory = ./adios-wrappers; })
  ];
in
# call each wrapper with empty args to get its output
# it differs from vanilla, so just package is `result` while changing package in the module is { }
(adios.eval root).modules
# builtins.mapAttrs (_: module: module.result) tree.modules
