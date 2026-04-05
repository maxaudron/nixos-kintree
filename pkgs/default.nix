final: prev:

let
  python = final.python312;
  pythonPkgs = python.pkgs;

  callPythonPackage = path: args:
    pythonPkgs.callPackage path args;

  lib-detect-testenv = callPythonPackage ./lib-detect-testenv.nix { };

  cli-exit-tools = callPythonPackage ./cli-exit-tools.nix {
    inherit lib-detect-testenv;
  };

  wrapt-timeout-decorator = callPythonPackage ./wrapt-timeout-decorator.nix {
    inherit cli-exit-tools lib-detect-testenv;
  };

  repath = callPythonPackage ./repath.nix { };

  flet-core = callPythonPackage ./flet-core.nix {
    inherit repath;
  };

  flet-runtime = callPythonPackage ./flet-runtime.nix {
    inherit flet-core;
  };

  flet = callPythonPackage ./flet.nix {
    inherit flet-runtime;
  };

  flet-client = final.callPackage ./flet-client.nix { };

  digikey-api = callPythonPackage ./digikey-api.nix { };

  mouser = callPythonPackage ./mouser.nix { };

  inventree = callPythonPackage ./inventree.nix { };

  kiutils = callPythonPackage ./kiutils.nix { };

  kintree = callPythonPackage ./kintree.nix {
    inherit digikey-api flet inventree kiutils mouser wrapt-timeout-decorator flet-client;
  };

in
{
  kintreePackages = {
    inherit
      cli-exit-tools
      digikey-api
      flet
      flet-client
      flet-core
      flet-runtime
      inventree
      kiutils
      kintree
      lib-detect-testenv
      mouser
      repath
      wrapt-timeout-decorator;
  };

  # Also expose kintree at top level for convenience
  inherit kintree flet-client;
}
