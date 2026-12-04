{ pkgs, ... }:

let
  fn-lock = pkgs.writeShellScriptBin "fn-lock" ''
    param=/sys/module/hid_apple/parameters/fnmode
    if [ "$(cat $param)" = 2 ]; then
      echo 1 > $param
      ${pkgs.libnotify}/bin/notify-send -a fn-lock -i input-keyboard "fn lock desligado" "F1–F12 controlam brilho, som e mídia"
    else
      echo 2 > $param
      ${pkgs.libnotify}/bin/notify-send -a fn-lock -i input-keyboard "fn lock ligado" "F1–F12 são teclas F de verdade"
    fi
  '';
in
{
  home.packages = [ fn-lock ];
}
