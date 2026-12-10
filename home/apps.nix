{ pkgs, ... }:

{
  home.packages = with pkgs; [
    zed-editor
    vscodium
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
    xprop
    opencode-desktop
  ];
}
