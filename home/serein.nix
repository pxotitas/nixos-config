{ config, pkgs, ... }:

let
  # o WebKit toca mídia via GStreamer: sem os plugins do core (queue, tee,
  # fakesink...) o player nem monta o pipeline; o libav é o fallback de
  # h264/aac quando o openh264/faad não dá conta
  gst = with pkgs.gst_all_1; [
    gstreamer
    gst-plugins-base
    gst-plugins-good
    gst-plugins-bad
    gst-libav
  ];
  app = "${config.home.homeDirectory}/.local/share/serein-app";

  # roda o AppImage extraído, fora do bwrap do appimage-run: lá dentro o Serein
  # não consegue criar o socket discord-ipc-0 (Discord Presence do Zed)
  serein = pkgs.writeShellScriptBin "serein" ''
    app=$(ls -t "$HOME"/AppImages/serein*.appimage 2>/dev/null | head -n1)
    [ -n "$app" ] || { ${pkgs.libnotify}/bin/notify-send serein "instala o AppImage pelo Gear Lever"; exit 1; }

    dir="$HOME/.local/share/serein-app"
    if [ ! -e "$dir/.stamp" ] || [ "$app" -nt "$dir/.stamp" ]; then
      rm -rf "$dir.new"
      appimage-run -x "$dir.new" "$app" >/dev/null || exit 1
      rm -rf "$dir"
      mv "$dir.new" "$dir"
      touch "$dir/.stamp"
    fi

    unset WAYLAND_DISPLAY
    export DISPLAY=''${DISPLAY:-:0} DESKTOPINTEGRATION=1
    export GST_PLUGIN_SYSTEM_PATH_1_0=${pkgs.lib.makeSearchPathOutput "out" "lib/gstreamer-1.0" gst}
    export GIO_EXTRA_MODULES=${pkgs.glib-networking}/lib/gio/modules
    exec "$dir/AppRun" "$@"
  '';
in
{
  home.packages = [ serein ];

  xdg.desktopEntries.serein = {
    name = "Serein";
    comment = "Discord nativo";
    exec = "serein %U";
    # o ícone só existe dentro do AppImage extraído, fora do tema de ícones
    icon = "${app}/usr/share/icons/hicolor/scalable/apps/serein.svg";
    categories = [ "Network" "InstantMessaging" ];
    # a janela (XWayland) se chama assim: docks e launchers ligam ela a este app
    settings.StartupWMClass = "cz.viceverse.serein";
  };
}
