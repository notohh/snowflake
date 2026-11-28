{ inputs, ... }:
{
  imports = [ inputs.flake-parts.flakeModules.easyOverlay ];

  perSystem =
    { config, pkgs, ... }:
    {
      overlayAttrs = {
        inherit (config.packages)
          curseforge
          ;
      };

      packages = {
        curseforge = pkgs.callPackage ./curseforge { };
      };
    };
}
