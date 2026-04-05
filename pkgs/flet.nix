{ lib, buildPythonPackage, fetchPypi, poetry-core, flet-runtime, watchdog, packaging, qrcode, cookiecutter, fastapi, uvicorn }:

buildPythonPackage rec {
  pname = "flet";
  version = "0.24.1";
  pyproject = true;

  src = fetchPypi {
    inherit pname version;
    hash = "sha256-dUmJ6DFMPKnwK0//LhqsThOV/HEhdVR+L4Sn8fD1YKE=";
  };

  build-system = [
    poetry-core
  ];

  dependencies = [
    flet-runtime
    watchdog
    packaging
    qrcode
    cookiecutter
    fastapi
    uvicorn
  ];

  doCheck = false;

  # Relax version constraints for newer nixpkgs
  dontCheckRuntimeDeps = true;
}
