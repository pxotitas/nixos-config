{ pkgs, ... }:

{
  home.packages = with pkgs; [
    firefox
    vscodium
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
