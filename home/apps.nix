{ inputs, pkgs, ... }:

{
  home.packages = with pkgs; [
    zed-editor
    godot
    inputs.rscode.packages.${pkgs.system}.default
    prismlauncher
    spotifast
    ente-auth
    nautilus
    mpv
    pwvucontrol
    grim
    slurp
    swappy
    xprop
  ];
}
