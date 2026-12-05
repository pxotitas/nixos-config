{ pkgs, ... }:

{
  home.pointerCursor = {
    enable = true;
    package = pkgs.callPackage ../pkgs/breezex-cursor.nix { };
    name = "BreezeX-Black";
    size = 16;
    gtk.enable = true;
    x11.enable = true;
  };

  gtk = {
    enable = true;
    iconTheme = {
      package = pkgs.papirus-icon-theme;
      name = "Papirus-Dark";
    };
  };

  qt = {
    enable = true;
    platformTheme.name = "gtk3";
  };

  dconf.settings."org/gnome/desktop/interface" = {
    color-scheme = "prefer-dark";
    cursor-theme = "BreezeX-Black";
    cursor-size = 16;
  };
}
