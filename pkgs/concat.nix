{ appimageTools, fetchurl }:

let
  pname = "concat";
  version = "0.2.13";

  src = fetchurl {
    url = "https://github.com/jub0t/Concat/releases/download/v${version}/Concat-${version}-x86_64.AppImage";
    hash = "sha256-MEV+ckhncaBJi0QP3SBo7opomMJMgu2z14ezi+RtOck=";
  };

  contents = appimageTools.extractType2 { inherit pname version src; };
in
appimageTools.wrapType2 {
  inherit pname version src;

  extraInstallCommands = ''
    for desktop in ${contents}/*.desktop; do
      install -Dm644 "$desktop" $out/share/applications/concat.desktop
      substituteInPlace $out/share/applications/concat.desktop --replace-quiet 'Exec=AppRun' 'Exec=concat'
      sed -i 's|^Exec=[^ ]*|Exec=concat|' $out/share/applications/concat.desktop
      break
    done
    if [ -d ${contents}/usr/share/icons ]; then
      cp -r ${contents}/usr/share/icons $out/share/
    fi
  '';
}
