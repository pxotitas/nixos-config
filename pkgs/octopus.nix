{
  lib,
  src,
  rustPlatform,
  pkg-config,
  wrapGAppsHook4,
  gtk4,
  gtk3,
  gtk4-layer-shell,
  glib,
  linux-pam,
  dbus,
}:

rustPlatform.buildRustPackage {
  pname = "octopus";
  version = "0.1.0";
  inherit src;

  cargoRoot = "companion";
  buildAndTestSubdir = "companion";
  cargoLock.lockFile = "${src}/companion/Cargo.lock";

  nativeBuildInputs = [ pkg-config wrapGAppsHook4 ];
  buildInputs = [ gtk4 gtk3 gtk4-layer-shell glib linux-pam dbus ];

  doCheck = false;

  postBuild = ''
    $CC -shared -fPIC -O2 -o tray-arrow.so waybar/tray-arrow.c \
      $(pkg-config --cflags --libs gtk+-3.0) -lm
  '';

  postInstall = ''
    install -Dm755 tray-arrow.so $out/lib/octopus/tray-arrow.so
  '';

  meta = {
    description = "A cozy material 3 shell for niri";
    homepage = "https://github.com/pxotitas/octopus";
    license = lib.licenses.gpl3Plus;
    mainProgram = "octopus";
  };
}
