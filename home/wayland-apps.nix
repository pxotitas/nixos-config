{ pkgs, inputs, ... }:

let
  serein-unwrapped = inputs.serein.packages.${pkgs.stdenv.hostPlatform.system}.serein;
  serein = pkgs.symlinkJoin {
    name = "serein";
    paths = [ serein-unwrapped ];
    nativeBuildInputs = [ pkgs.makeWrapper ];
    postBuild = ''
      wrapProgram $out/bin/serein \
        --unset WAYLAND_DISPLAY \
        --run 'export DISPLAY=''${DISPLAY:-:0}'

      desktop=share/applications/cz.viceverse.serein.desktop
      rm $out/$desktop
      sed "s|^Exec=.*|Exec=$out/bin/serein %U|" ${serein-unwrapped}/$desktop > $out/$desktop
    '';
  };
in
{
  home.packages = [ serein ];

  xdg.desktopEntries = {
    spotifast = {
      name = "Spotifast";
      genericName = "Music Player";
      exec = "env WINIT_UNIX_BACKEND=wayland spotifast %u";
      icon = "spotifast";
      categories = [ "AudioVideo" "Audio" "Player" "Music" ];
      mimeType = [ "x-scheme-handler/spotify" ];
      settings.StartupWMClass = "spotifast";
    };
  };
}
