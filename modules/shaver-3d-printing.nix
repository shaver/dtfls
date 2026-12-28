{ inputs, ... }: {
  flake.modules.hjem.shaver-3d-printing =
    { lib, pkgs, ... }:
    {
      packages = [
        inputs.bambu-studio.packages.${pkgs.stdenv.hostPlatform.system}.default

        (pkgs.runCommandLocal "3mf-title" { meta.mainProgram = "3mf-title"; } ''
          mkdir -p $out/bin
          substitute ${../scripts/3mf-title} $out/bin/3mf-title \
            --replace-fail '#!/usr/bin/env python3' '#!${lib.getExe pkgs.python3}'
          chmod +x $out/bin/3mf-title
        '')
      ];
    };

  flake.modules.nixos.shaver-3d-printing = {
  };
}
