{ pkgs, ... }:

let
  # abre o Aurora e, depois do login (linha "library:" no log, que é recriado
  # a cada abertura), fecha a janela: com close_to_tray ele vai pra bandeja
  aurora-tray = pkgs.writeShellScriptBin "aurora-tray" ''
    app=$(ls -t "$HOME"/AppImages/aurora*.appimage 2>/dev/null | head -n1)
    [ -n "$app" ] || exit 1
    log="$HOME/.config/steaminrust/aurora.log"
    mark=$(mktemp)
    trap 'rm -f "$mark"' EXIT

    "$app" "$@" &

    for _ in $(seq 180); do
      sleep 0.5
      [ "$log" -nt "$mark" ] && grep -q "client::pics: library:" "$log" && break
    done

    id=$(niri msg -j windows | ${pkgs.jq}/bin/jq -r '.[] | select(.app_id == "SteamInRust") | .id' | head -n1)
    [ -n "$id" ] && niri msg action close-window --id "$id"
  '';
in
{
  home.packages = [ aurora-tray ];
}
