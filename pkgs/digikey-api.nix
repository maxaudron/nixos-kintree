{ lib, buildPythonPackage, fetchFromGitHub, requests, inflection, certifi, urllib3, oauthlib, requests-oauthlib, certauth }:

buildPythonPackage rec {
  pname = "digikey-api";
  version = "unstable-2024-01-01";
  format = "setuptools";

  src = fetchFromGitHub {
    owner = "hurricaneJoef";
    repo = "digikey-api";
    rev = "master";
    hash = "sha256-xL/+uiRtJGzmHgqFZgUM8AByH6Mm3pA7RE/tS2/hnOo=";
  };

  propagatedBuildInputs = [
    requests
    inflection
    certifi
    urllib3
    oauthlib
    requests-oauthlib
    certauth
  ];

  doCheck = false;

  meta = {
    description = "Python client for Digi-Key API";
    homepage = "https://github.com/hurricaneJoef/digikey-api";
  };
}
