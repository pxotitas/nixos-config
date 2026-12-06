{ pkgs, inputs, ... }:

let
  serein = pkgs.symlinkJoin {
    name = "serein";
    paths = [ inputs.serein.packages.${pkgs.stdenv.hostPlatform.system}.serein ];
    nativeBuildInputs = [ pkgs.makeWrapper ];
    postBuild = ''
      wrapProgram $out/bin/serein \
        --unset WAYLAND_DISPLAY \
        --run 'export DISPLAY=''${DISPLAY:-:0}'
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
