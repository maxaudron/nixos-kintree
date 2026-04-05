{ lib, buildPythonPackage, fetchPypi, setuptools, requests, urllib3 }:

buildPythonPackage rec {
  pname = "inventree";
  version = "0.23.1";
  pyproject = true;

  src = fetchPypi {
    inherit pname version;
    hash = "sha256-QqRR2IupTphPeR1k0mhZKX0pFC5PBoOCNm6V/M5TNaI=";
  };

  build-system = [
    setuptools
  ];

  dependencies = [
    requests
    urllib3
  ];

  doCheck = false;

  meta = {
    description = "Python interface to InvenTree API";
    homepage = "https://pypi.org/project/inventree/";
  };
}
