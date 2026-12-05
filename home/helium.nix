{ pkgs, ... }:

let
  helium = pkgs.writeShellScriptBin "helium" ''
    app=$(find "$HOME/AppImages" "$HOME/Applications" -maxdepth 1 -iname '*helium*.appimage' 2>/dev/null | head -n1)
    if [ -z "$app" ]; then
      ${pkgs.libnotify}/bin/notify-send "helium" "instala o AppImage pelo Gear Lever primeiro"
      exit 1
    fi
    exec "$app" --ozone-platform-hint=auto --disable-video-capture-use-gpu-memory-buffer "$@"
  '';
in
{
  home.packages = [ helium ];

  home.sessionVariables.BROWSER = "helium";

  xdg.dataFile."applications/helium-browser.desktop".text = ''
    [Desktop Entry]
    Type=Application
    Name=Helium
    Exec=helium %U
    Icon=helium
    Terminal=false
    NoDisplay=true
    Categories=Network;WebBrowser;
    MimeType=text/html;x-scheme-handler/http;x-scheme-handler/https;x-scheme-handler/about;x-scheme-handler/unknown;
  '';
}
