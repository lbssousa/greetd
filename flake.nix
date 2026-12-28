{
  description = "greetd with lbssousa's patches, built from the nixpkgs package";

  # Consumers should follow the nixpkgs of github:lbssousa/noctalia-nix: that is
  # the revision the CI builds with, so the derivation is the cached one.
  nixConfig = {
    extra-substituters = [ "https://lbssousa-noctalia.cachix.org" ];
    extra-trusted-public-keys = [
      "lbssousa-noctalia.cachix.org-1:pzuER80zi7qmrqjkVy/2sifDJogy+QR9F9z/p4CBjF4="
    ];
  };

  inputs.nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";

  outputs =
    { self, nixpkgs }:
    let
      forEachSystem = nixpkgs.lib.genAttrs [ "x86_64-linux" ];
    in
    {
      packages = forEachSystem (system: rec {
        greetd = nixpkgs.legacyPackages.${system}.greetd.overrideAttrs { src = self; };
        default = greetd;
      });
    };
}
