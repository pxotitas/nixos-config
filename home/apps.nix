{ inputs, pkgs, ... }:

{
  home.packages = with pkgs; [
    zed-editor
    godot
    inputs.rscode.packages.${pkgs.system}.default
    prismlauncher
    spotifast
    obsidian
    ente-auth
    localsend
    nautilus
    mpv
    pwvucontrol
    grim
    slurp
    swappy
    xprop
    opencode-desktop
  ];
}
