{ lib, buildPythonPackage, fetchPypi, poetry-core, flet-core, oauthlib, httpx }:

buildPythonPackage rec {
  pname = "flet-runtime";
  version = "0.24.1";
  pyproject = true;

  src = fetchPypi {
    pname = "flet_runtime";
    inherit version;
    hash = "sha256-iPv5FrZqhMoE5eLjALnV0XAWQu89D9hqrj6qa5Hp2us=";
  };

  build-system = [
    poetry-core
  ];

  dependencies = [
    flet-core
    oauthlib
    httpx
  ];

  doCheck = false;
}
