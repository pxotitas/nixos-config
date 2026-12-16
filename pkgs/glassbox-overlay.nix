{
  python3Packages,
  fetchFromGitHub,
  wrapGAppsHook3,
  gobject-introspection,
  gtk3,
  gtk-layer-shell,
  webkitgtk_4_1,
  glib-networking,
  gst_all_1,
  libayatana-appindicator,
}:

python3Packages.buildPythonApplication {
  pname = "glassbox-overlay";
  version = "0.1.0-unstable-2026-10-06";
  pyproject = true;

  src = fetchFromGitHub {
    owner = "FluffCycle";
    repo = "glassbox-overlay";
    rev = "597a5583102b32e2ca53f9e9507fca25ca1a8f40";
    hash = "sha256-NYrTE4BIPVPbaTpb1KXRbVVHwZymEe6PnKhokxD0VKI=";
  };

  build-system = [ python3Packages.setuptools ];
  dependencies = with python3Packages; [ pygobject3 pycairo ];
  nativeBuildInputs = [ wrapGAppsHook3 gobject-introspection ];
  buildInputs = [
    gtk3
    gtk-layer-shell
    webkitgtk_4_1
    glib-networking
    libayatana-appindicator
    gst_all_1.gst-plugins-base
    gst_all_1.gst-plugins-good
    gst_all_1.gst-libav
  ];

  postInstall = ''
    install -Dm644 glassbox_overlay/glassbox-overlay.svg $out/share/icons/hicolor/scalable/apps/glassbox-overlay.svg
    install -Dm644 glassbox_overlay/glassbox-overlay.desktop $out/share/applications/glassbox-overlay.desktop
  '';

  meta.mainProgram = "glassbox-overlay";
}
