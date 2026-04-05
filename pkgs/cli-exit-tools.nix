{ lib, buildPythonPackage, fetchPypi, setuptools, setuptools-scm, click, lib-detect-testenv }:

buildPythonPackage rec {
  pname = "cli-exit-tools";
  version = "1.2.6";
  pyproject = true;

  src = fetchPypi {
    pname = "cli_exit_tools";
    inherit version;
    hash = "sha256-521LYo+KW7bbv7qPti1hJHk5YNuiUufnoniXBl/Eh+E=";
  };

  build-system = [
    setuptools
    setuptools-scm
  ];

  dependencies = [
    click
    lib-detect-testenv
  ];

  doCheck = false;
}
