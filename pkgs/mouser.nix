{ lib, buildPythonPackage, fetchPypi, poetry-core, click, requests }:

buildPythonPackage rec {
  pname = "mouser";
  version = "0.1.6";
  pyproject = true;

  src = fetchPypi {
    inherit pname version;
    hash = "sha256-Fkxv9hRfUZ/GCWNySiPo+xB0EyK4k0oP6nLS4loRkyg=";
  };

  build-system = [
    poetry-core
  ];

  dependencies = [
    click
    requests
  ];

  doCheck = false;

  meta = {
    description = "Python wrapper for Mouser API";
    homepage = "https://pypi.org/project/mouser/";
  };
}
