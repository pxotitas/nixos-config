{ pkgs, ... }:

let
  # Krita no Wayland nativo quebra no niri (tablet, popups, canvas); roda pelo XWayland via xwayland-satellite.
  krita = pkgs.symlinkJoin {
    name = "krita-xwayland";
    paths = [ pkgs.krita ];
    nativeBuildInputs = [ pkgs.makeWrapper ];
    postBuild = ''
      wrapProgram $out/bin/krita --set QT_QPA_PLATFORM xcb
    '';
  };
in
{
  home.packages = [
    krita
    pkgs.photocraft
    (pkgs.callPackage ../pkgs/concat.nix { })
  ];
}
