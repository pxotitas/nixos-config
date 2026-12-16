{
  lib,
  stdenv,
  fetchurl,
  autoPatchelfHook,
  makeWrapper,
  alsa-lib,
  libGL,
  libx11,
  libxcb,
  libxcursor,
  libxi,
  libxkbcommon,
  libxrandr,
  udev,
  vulkan-loader,
  wayland,
}:

stdenv.mkDerivation (finalAttrs: {
  pname = "rustudio";
  version = "0.11.2";

  src = fetchurl {
    url = "https://github.com/rustudio-org/rustudio/releases/download/v${finalAttrs.version}/rustudio-linux-x86_64.tar.gz";
    sha256 = "a568ff9c6077f034025005cdb3929cd5b52382bd9da56de866fc0f94b59de89e";
  };

  nativeBuildInputs = [ autoPatchelfHook makeWrapper ];
  buildInputs = [ alsa-lib stdenv.cc.cc.lib udev ];

  # Carregadas via dlopen (winit/wgpu), o autoPatchelf não acha sozinho.
  runtimeDependencies = [
    libGL
    libx11
    libxcb
    libxcursor
    libxi
    libxkbcommon
    libxrandr
    vulkan-loader
    wayland
  ];

  dontConfigure = true;
  dontBuild = true;

  installPhase = ''
    runHook preInstall
    HOME=$TMPDIR sh ./install.sh --prefix $out
    rm $out/bin/rustudio
    makeWrapper $out/lib/rustudio/rustudio $out/bin/rustudio \
      --set-default RUSTUDIO_API_DUMP $out/lib/rustudio/api-dump.json \
      --set-default RUSTUDIO_SUITE_PLUGINS_DIR $out/lib/rustudio/plugins
    runHook postInstall
  '';

  meta = {
    description = "Editor nativo de places do Roblox";
    homepage = "https://github.com/rustudio-org/rustudio";
    license = lib.licenses.gpl3Only;
    mainProgram = "rustudio";
    platforms = [ "x86_64-linux" ];
  };
})
