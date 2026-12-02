_: {
  flake.overlays.faugus-launcher = _: prev: {
    faugus-launcher = prev.faugus-launcher.overrideAttrs (
      let
        version = "2.5.6";
      in
      {
        src = prev.fetchFromGitHub {
          inherit version;
          owner = "Faugus";
          repo = "faugus-launcher";
          rev = version;
          hash = "sha256-n3NY9SVSLCLfWBsgF+WChPq+tUFiFD0n0loPiEzBmLQ=";
        };
      }
    );
  };
}
