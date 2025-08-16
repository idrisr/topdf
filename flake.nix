{
  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/25.05";
    flake-utils.url = "github:numtide/flake-utils";
  };

  outputs = { nixpkgs, flake-utils, ... }:
    flake-utils.lib.eachDefaultSystem (system:
      let
        compiler = "ghc984";
        docker = pkgs.dockerTools.buildImage {
          name = "topdf";
          config = { Cmd = [ "${topdf}/bin/topdf" ]; };
        };
        pkgs = nixpkgs.legacyPackages.${system};
        topdf = pkgs.haskell.packages.${compiler}.callPackage ./topdf { };

        topdfW = pkgs.stdenvNoCC.mkDerivation {
          meta.mainProgram = "topdf";
          name = "topdf";
          pname = "topdf";
          dontUnpack = true;
          nativeBuildInputs = [ pkgs.makeWrapper ];
          installPhase = ''
            mkdir -p "$out/bin"
            cp ${topdf}/bin/topdf $out/bin/topdf
            wrapProgram $out/bin/topdf --set PATH ${
              pkgs.lib.makeBinPath (with pkgs; [ img2pdf ocrmypdf])
            }
          '';
        };
      in
      {
        packages = {
          default = topdfW;
          inherit docker;
        };
        devShells.default = pkgs.mkShell {
          buildInputs =
            with pkgs.haskell.packages."${compiler}";
            [
              fourmolu
              cabal-fmt
              implicit-hie
              ghcid
              cabal2nix
              ghc
              pkgs.ghciwatch
              cabal-install
              pkgs.haskell-language-server
              pkgs.zlib
              pkgs.img2pdf
              pkgs.ocrmypdf
            ];
        };
      });
}
