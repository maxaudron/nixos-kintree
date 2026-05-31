{
  lib,
  stdenv,
  fetchzip,
  autoPatchelfHook,
  gtk3,
  glib,
  gdk-pixbuf,
  cairo,
  pango,
  harfbuzz,
  atk,
  gst_all_1,
  libepoxy,
  libX11,
  libXcursor,
  libXi,
  libXrandr,
  mpv,
}:

stdenv.mkDerivation rec {
  pname = "flet-client";
  version = "0.24.1";

  src = fetchzip {
    url = "https://github.com/flet-dev/flet/releases/download/v${version}/flet-linux-amd64.tar.gz";
    hash = "sha256-8EQ0oJDPmFoOOjzYw28hWPKkDULXa0wW7fsfmzdUMfs=";
    stripRoot = false;
  };

  nativeBuildInputs = [
    autoPatchelfHook
  ];

  buildInputs = [
    gtk3
    glib
    gdk-pixbuf
    cairo
    pango
    harfbuzz
    atk
    gst_all_1.gstreamer
    gst_all_1.gst-plugins-base
    libepoxy
    libX11
    libXcursor
    libXi
    libXrandr
    mpv
  ];

  runtimeDependencies = [
    gtk3
    gst_all_1.gstreamer
    gst_all_1.gst-plugins-base
    gst_all_1.gst-plugins-good
    mpv
  ];

  # libmpv.so.1 is needed but nixpkgs has libmpv.so.2
  autoPatchelfIgnoreMissingDeps = [ "libmpv.so.1" ];

  installPhase = ''
    runHook preInstall
    mkdir -p $out/bin $out/lib
    cp -r flet $out/app

    # Create libmpv.so.1 symlink pointing to libmpv.so.2 (ABI mostly compatible)
    ln -s ${mpv}/lib/libmpv.so.2 $out/app/lib/libmpv.so.1

    ln -s $out/app/flet $out/bin/flet
    runHook postInstall
  '';

  meta = with lib; {
    description = "Flet client (Flutter-based GUI) for Python flet library";
    homepage = "https://github.com/flet-dev/flet";
    license = licenses.asl20;
    platforms = [ "x86_64-linux" ];
  };
}
