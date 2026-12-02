{ inputs, lib, ... }:
let
  importDir =
    dir:
    lib.mapAttrsToList (n: _: dir + "/${n}") (
      lib.filterAttrs (n: t: t == "regular" && lib.hasSuffix ".nix" n) (builtins.readDir dir)
    );
in
{
  imports = [
    inputs.nvf.homeModules.default
  ];
  programs.nvf = {
    enable = true;
    settings = {
      imports = (importDir ./plugins) ++ (importDir ./settings);
    };
  };
}
