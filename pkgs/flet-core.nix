{ lib, buildPythonPackage, fetchPypi, poetry-core, repath }:

buildPythonPackage rec {
  pname = "flet-core";
  version = "0.24.1";
  pyproject = true;

  src = fetchPypi {
    pname = "flet_core";
    inherit version;
    hash = "sha256-ETcQmuxDt4qRH0YKVuDkWBtMQRulPlxo/nhVAufolJg=";
  };

  build-system = [
    poetry-core
  ];

  dependencies = [
    repath
  ];

  doCheck = false;
}
