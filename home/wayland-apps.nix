{ pkgs, ... }:

let
  serein = pkgs.writeShellScriptBin "serein" ''
    app=$(ls -t "$HOME"/AppImages/serein*.appimage 2>/dev/null | head -n1)
    [ -n "$app" ] || { ${pkgs.libnotify}/bin/notify-send serein "instala o AppImage pelo Gear Lever"; exit 1; }
    unset WAYLAND_DISPLAY
    export DISPLAY=''${DISPLAY:-:0} DESKTOPINTEGRATION=1
    exec "$app" "$@"
  '';
in
{
  home.packages = [ serein ];

  xdg.desktopEntries = {
    serein = {
      name = "Serein";
      comment = "Discord nativo";
      exec = "serein %U";
      icon = "serein";
      categories = [ "Network" "InstantMessaging" ];
    };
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
