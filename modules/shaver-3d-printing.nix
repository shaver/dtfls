{ inputs, ... }: {
  flake.modules.hjem.shaver-3d-printing =
    { pkgs, ... }:
    {
      packages = [
        pkgs.prusa-slicer
        pkgs.orca-slicer
        # pkgs.bambu-studio # derivation is outdated and I don't want to fix it, so: flatpak
      ];
    };

  flake.modules.nixos.shaver-3d-printing = {
    imports = [ inputs.nix-flatpak.nixosModules.nix-flatpak ];
    services.flatpak = {
      enable = true;
      packages = [
        "com.bambulab.BambuStudio"
      ];
    };

  };
}
