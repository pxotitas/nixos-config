{
  lib,
  src,
  rustPlatform,
  pkg-config,
  wrapGAppsHook4,
  gtk4,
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
  buildInputs = [ gtk4 gtk4-layer-shell glib linux-pam dbus ];

  doCheck = false;

  meta = {
    description = "A cozy material 3 shell for niri";
    homepage = "https://github.com/pxotitas/octopus";
    license = lib.licenses.gpl3Plus;
    mainProgram = "octopus";
  };
}
