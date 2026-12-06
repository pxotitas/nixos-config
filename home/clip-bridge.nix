{ pkgs, lib, ... }:

let
  # copia o clipboard do Wayland pro X11 (o xwayland-satellite não repassa)
  sync = pkgs.writeShellScript "clip-bridge-sync" ''
    export PATH=${lib.makeBinPath (with pkgs; [ wl-clipboard xclip coreutils gnugrep ])}
    cat >/dev/null

    types=$(wl-paste --list-types 2>/dev/null) || exit 0
    # o satellite repassa pro Wayland só o tipo que o xclip anuncia: texto
    # precisa ir como mime, senão o navegador não enxerga (só UTF8_STRING)
    if type=$(printf '%s\n' "$types" | grep -m1 '^image/'); then
      target=$type
    elif type=$(printf '%s\n' "$types" | grep -m1 -E '^(text/plain;charset=utf-8|text/plain|UTF8_STRING)$'); then
      target="text/plain;charset=utf-8"
    else
      exit 0
    fi

    tmp=$(mktemp)
    trap 'rm -f "$tmp"' EXIT
    wl-paste --no-newline --type "$type" >"$tmp" 2>/dev/null || exit 0

    last="$XDG_RUNTIME_DIR/clip-bridge.sum"
    sum=$(sha1sum <"$tmp")
    [ "$sum" = "$(cat "$last" 2>/dev/null)" ] && exit 0
    printf '%s' "$sum" >"$last"

    DISPLAY=''${DISPLAY:-:0} xclip -selection clipboard -t "$target" -i "$tmp"
  '';
in
{
  systemd.user.services.clip-bridge = {
    Unit = {
      Description = "ponte de clipboard Wayland -> X11";
      PartOf = [ "graphical-session.target" ];
      After = [ "graphical-session.target" ];
    };
    Service = {
      ExecStart = "${pkgs.wl-clipboard}/bin/wl-paste --watch ${sync}";
      Restart = "on-failure";
      RestartSec = 2;
    };
    Install.WantedBy = [ "graphical-session.target" ];
  };
}
