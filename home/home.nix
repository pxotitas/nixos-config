{ config, user, ... }:

{
  imports = [
    ./octopus.nix
    ./fish.nix
    ./apps.nix
    ./creative.nix
    ./idle.nix
    ./dev.nix
    ./theme.nix
    ./hide-kde.nix
    ./helium.nix
    ./wayland-apps.nix
    ./serein.nix
    ./yapfast.nix
    ./aurora.nix
    ./matugen.nix
    ./fn-lock.nix
    ./gearlever-fix.nix
    ./rustudio.nix
  ];

  home.username = user;
  home.homeDirectory = "/home/${user}";
  home.stateVersion = "26.11";

  xdg.enable = true;
  xdg.userDirs = {
    enable = true;
    createDirectories = true;
    desktop = "${config.home.homeDirectory}/Área de trabalho";
    documents = "${config.home.homeDirectory}/Documentos";
    download = "${config.home.homeDirectory}/Downloads";
    music = "${config.home.homeDirectory}/Música";
    pictures = "${config.home.homeDirectory}/Imagens";
    videos = "${config.home.homeDirectory}/Vídeos";
    templates = "${config.home.homeDirectory}/Modelos";
    publicShare = "${config.home.homeDirectory}/Público";
  };

  home.sessionPath = [ "$HOME/.local/bin" "$HOME/.cargo/bin" ];

  programs.home-manager.enable = true;
}
