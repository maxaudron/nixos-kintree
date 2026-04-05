{ lib, buildPythonPackage, fetchPypi, setuptools, setuptools-scm, cli-exit-tools, dill, lib-detect-testenv, multiprocess, psutil, wrapt }:

buildPythonPackage rec {
  pname = "wrapt-timeout-decorator";
  version = "1.5.1";
  pyproject = true;

  src = fetchPypi {
    pname = "wrapt_timeout_decorator";
    inherit version;
    hash = "sha256-APFWRtuJximqGxVm9MHPAK5toL7s4pBQOfHNemBQamc=";
  };

  build-system = [
    setuptools
    setuptools-scm
  ];

  dependencies = [
    cli-exit-tools
    dill
    lib-detect-testenv
    multiprocess
    psutil
    wrapt
  ];

  doCheck = false;

  meta = {
    description = "Timeout decorator using wrapt";
    homepage = "https://pypi.org/project/wrapt-timeout-decorator/";
  };
}
