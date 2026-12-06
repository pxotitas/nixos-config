{ ... }:

{
  xdg.desktopEntries.spotifast = {
    name = "Spotifast";
    genericName = "Music Player";
    exec = "env WINIT_UNIX_BACKEND=wayland spotifast %u";
    icon = "spotifast";
    categories = [ "AudioVideo" "Audio" "Player" "Music" ];
    mimeType = [ "x-scheme-handler/spotify" ];
    settings.StartupWMClass = "spotifast";
  };
}
