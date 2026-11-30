{
  description = "Nix packaging for Octopus";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
  };

  outputs =
    { nixpkgs, ... }:
    let
      forAllSystems = nixpkgs.lib.genAttrs nixpkgs.lib.systems.flakeExposed;
    in
    {
      packages = forAllSystems (
        system:
        let
          pkgs = nixpkgs.legacyPackages.${system};
        in
        {
          octopus = pkgs.callPackage ./packages/octopus { };
        }
      );

      checks = forAllSystems (
        system:
        let
          pkgs = nixpkgs.legacyPackages.${system};
          octopus = pkgs.callPackage ./packages/octopus { };
        in
        {
          octopus = pkgs.callPackage ./packages/octopus/smoke-test.nix { inherit octopus; };
        }
      );
    };
}