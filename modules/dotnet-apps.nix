{ pkgs, ... }:

# libs pra apps .NET/Avalonia pré-compilados (ex: Flarial Launcher)
{
  programs.nix-ld.libraries = with pkgs; [
    fontconfig
    freetype
    icu
    openssl
    xorg.libX11
    xorg.libICE
    xorg.libSM
    xorg.libXcursor
    xorg.libXext
    xorg.libXi
    xorg.libXrandr
    xorg.libXrender
  ];
}
