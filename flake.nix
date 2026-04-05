{
  description = "Ki-nTree - Fast part creation in KiCad and InvenTree";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-25.11";
    flake-utils.url = "github:numtide/flake-utils";
  };

  outputs = { self, nixpkgs, flake-utils }:
    let
      overlay = import ./pkgs;
    in
    {
      overlays.default = overlay;
    }
    //
    flake-utils.lib.eachDefaultSystem (system:
      let
        pkgs = import nixpkgs {
          inherit system;
          overlays = [ overlay ];
        };

      in
      {
        packages = {
          default = pkgs.kintree;
          inherit (pkgs) kintree flet-client;
        } // pkgs.kintreePackages;

        apps.default = {
          type = "app";
          program = "${pkgs.kintree}/bin/kintree";
        };

        devShells.default = pkgs.mkShell {
          buildInputs = [
            (pkgs.python312.withPackages (ps: [
              ps.poetry-core
              ps.pip
            ]))
            pkgs.poetry
          ];

          shellHook = ''
            echo "Ki-nTree development shell"
            echo "Run 'poetry install' to set up the development environment"
          '';
        };
      }
    );
}

