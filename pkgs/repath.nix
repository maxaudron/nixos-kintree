{ lib, buildPythonPackage, fetchPypi, setuptools, six }:

buildPythonPackage rec {
  pname = "repath";
  version = "0.9.0";
  pyproject = true;

  src = fetchPypi {
    inherit pname version;
    hash = "sha256-gpITm6xqDkP9nXBgXU6NrrJdRmcuSE7TGiTHzgrvD7c=";
  };

  build-system = [
    setuptools
  ];

  dependencies = [
    six
  ];

  doCheck = false;
}
