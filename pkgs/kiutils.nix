{ lib, buildPythonPackage, fetchPypi, setuptools }:

buildPythonPackage rec {
  pname = "kiutils";
  version = "1.4.8";
  pyproject = true;

  src = fetchPypi {
    inherit pname version;
    hash = "sha256-GMWAMoPlec/odylV53AlSNcTng/GMNqlee1rK3Z9uEY=";
  };

  build-system = [
    setuptools
  ];

  doCheck = false;

  meta = {
    description = "KiCad file parser library";
    homepage = "https://github.com/mvnmgrx/kiutils";
  };
}
