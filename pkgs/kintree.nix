{ lib
, buildPythonApplication
, fetchFromGitHub
, poetry-core
, digikey-api
, setuptools
, flet
, thefuzz
, inventree
, kiutils
, mouser
, multiprocess
, pyyaml
, validators
, wrapt-timeout-decorator
, cloudscraper
, makeWrapper
, copyDesktopItems
, makeDesktopItem
, mpv
, flet-client
, pyserial
}:

buildPythonApplication rec {
  pname = "kintree";
  version = "1.2.1";
  pyproject = true;

  src = fetchFromGitHub {
    owner = "sparkmicro";
    repo = "Ki-nTree";
    rev = "main";
    hash = "sha256-h6Xet+tzrEeIm3+rY0/hvRYQ+ZpxM1WIRSmbGD22/9s=";
  };

  patches = [
    ./0001-add-barcode-support.patch
    ./0002-add-support-for-serial-barcode-input.patch
    ./0003-fix-barcode-supplier-matching.patch
    ./0004-workaround-for-broken-digikey-datasheet-links.patch
    ./0005-api-debug-logging.patch
    ./0006-one-page-layout-for-gui.patch
    ./0007-add-next-IPN-button-and-cli-arg.patch
  ];

  postPatch = ''
    substituteInPlace pyproject.toml \
      --replace-fail 'flet = "0.24.1"' 'flet = ">=0.24.1"' \
      --replace-fail 'setuptools = "^75.6.0"' 'setuptools = ">=75.6.0"' \
      --replace-fail 'validators = "^0.34.0"' 'validators = ">=0.34.0"'
  '';

  nativeBuildInputs = [
    copyDesktopItems
  ];

  build-system = [
    poetry-core
  ];

  desktopItems = [
    (makeDesktopItem {
      name = "kintree";
      exec = "kintree";
      icon = "kintree";
      desktopName = "Ki-nTree";
      comment = "Fast part creation in KiCad and InvenTree";
      categories = [ "Development" "Electronics" ];
    })
  ];

  dependencies = [
    digikey-api
    setuptools
    flet
    thefuzz
    inventree
    kiutils
    mouser
    multiprocess
    pyyaml
    validators
    wrapt-timeout-decorator
    cloudscraper
    pyserial
  ];

  # Flet needs the flutter client and mpv for media
  makeWrapperArgs = [
    "--prefix" "PATH" ":" "${lib.makeBinPath [ mpv flet-client ]}"
    # Point flet to use our patched 0.24.1 client instead of downloading
    "--set" "FLET_VIEW_PATH" "${flet-client}/app"
  ];

  postInstall = ''
    install -Dm644 $src/images/logo.png $out/share/icons/hicolor/128x128/apps/kintree.png
  '';

  # Skip tests as they require network access and GUI
  doCheck = false;

  # Disable runtime dependency check - flet has version metadata issues
  dontCheckRuntimeDeps = true;

  meta = with lib; {
    description = "Fast part creation in KiCad and InvenTree";
    homepage = "https://github.com/sparkmicro/Ki-nTree";
    license = licenses.gpl3Plus;
    maintainers = [ ];
    mainProgram = "kintree";
    platforms = platforms.linux;
  };
}
