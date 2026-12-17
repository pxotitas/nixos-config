{ pkgs, ... }:

# libs do CEF (Atividades) e VA-API pro Discord Phoenix em ~/.local/opt
{
  programs.nix-ld.libraries = with pkgs; [
    at-spi2-core
    cairo
    cups
    expat
    libgbm
    libva
    pango
    libxcomposite
    libxdamage
    libxfixes
  ];
}
