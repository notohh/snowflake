{
  inputs,
  pkgs,
  lib,
  ...
}:
let
  inherit (pkgs.stdenv.hostPlatform) system;
in
{
  programs.hyprland = {
    enable = true;
    withUWSM = true;
    package = inputs.hyprland.packages.${system}.hyprland;
    portalPackage = inputs.hyprland.packages.${system}.xdg-desktop-portal-hyprland;
  };
  environment.etc =
    let
      lua = [
        ./lua/settings.lua
        ./lua/hyprland.lua
        ./lua/animation.lua
        ./lua/binds.lua
        ./lua/rules.lua
      ];
    in
    builtins.listToAttrs (
      map (e: {
        name = "xdg/hypr/${lib.baseNameOf e}";
        value = {
          source = e;
        };
      }) lua
    );
}
