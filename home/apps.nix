{ pkgs, ... }:

{
  home.packages = with pkgs; [
    firefox
    zed-editor
    prismlauncher
    spotifast
    ente-auth
    localsend
    nautilus
    mpv
    pavucontrol
    grim
    slurp
    swappy
  ];
}
