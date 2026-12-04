{ stdenvNoCC, fetchurl }:

stdenvNoCC.mkDerivation rec {
  pname = "breezex-cursor";
  version = "2.0.1";

  src = fetchurl {
    url = "https://github.com/ful1e5/BreezeX_Cursor/releases/download/v${version}/BreezeX-Black.tar.xz";
    hash = "sha256-dzt1UjdIFzQJ7mIoQbD3Sx6AYXpcWz3LtTp6w9BswjM=";
  };

  sourceRoot = ".";

  installPhase = ''
    mkdir -p $out/share/icons
    cp -r BreezeX-Black $out/share/icons/
  '';
}
