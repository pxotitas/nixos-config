{ pkgs, lib, ... }:

let
  # o xclip anuncia em TARGETS só o átomo passado em -t; o patch permite
  # anunciar alvos extras, para clientes que checam TARGETS antes de colar
  xclip = pkgs.xclip.overrideAttrs (old: {
    patches = (old.patches or [ ]) ++ [ ../pkgs/xclip-extra-targets.patch ];
  });

  # copia o clipboard do Wayland pro X11 (o xwayland-satellite não repassa)
  sync = pkgs.writeShellScript "clip-bridge-sync" ''
    export PATH=${lib.makeBinPath [ pkgs.wl-clipboard xclip pkgs.coreutils pkgs.gnugrep ]}
    cat >/dev/null

    types=$(wl-paste --list-types 2>/dev/null) || exit 0

    pick() {
      printf '%s\n' "$types" | grep -qx "$1" && { type=$1; return 0; }
      return 1
    }

    extras=""
    if type=$(printf '%s\n' "$types" | grep -m1 '^image/'); then
      target=$type
    elif pick 'text/uri-list'; then
      target='text/uri-list'
      extras='text/plain,text/plain;charset=utf-8,UTF8_STRING,STRING,TEXT'
    elif pick 'text/plain;charset=utf-8' || pick 'text/plain' || pick 'UTF8_STRING' || pick 'text/html'; then
      # UTF8_STRING primeiro: é o que o Serein (Tauri) procura; os mimes
      # ficam anunciados pro WebKit e pros apps X11 mais chatos
      target='UTF8_STRING'
      extras='text/plain,text/plain;charset=utf-8,STRING,TEXT'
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

    XCLIP_EXTRA_TARGETS="$extras" DISPLAY=''${DISPLAY:-:0} xclip -selection clipboard -t "$target" -i "$tmp"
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
