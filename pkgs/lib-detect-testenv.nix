{ lib, buildPythonPackage, fetchPypi, setuptools, setuptools-scm }:

buildPythonPackage rec {
  pname = "lib-detect-testenv";
  version = "2.0.8";
  pyproject = true;

  src = fetchPypi {
    pname = "lib_detect_testenv";
    inherit version;
    hash = "sha256-llJ7MRRyfnDoD2ccIEoiWuaqrxF5g/j6T1blQrI2jUM=";
  };

  build-system = [
    setuptools
    setuptools-scm
  ];

  doCheck = false;
}
