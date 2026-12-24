{ ... }:

{
  imports = [
    ./hardware-configuration.nix
    ./macbook.nix
    ./libinput-fix.nix
    ../../modules/nix.nix
    ../../modules/boot.nix
    ../../modules/locale.nix
    ../../modules/users.nix
    ../../modules/network.nix
    ../../modules/audio.nix
    ../../modules/bluetooth.nix
    ../../modules/airpods.nix
    ../../modules/power.nix
    ../../modules/login.nix
    ../../modules/niri.nix
    ../../modules/fonts.nix
    ../../modules/flatpak.nix
    ../../modules/appimage.nix
    ../../modules/serein.nix
    ../../modules/discord-phoenix.nix
    ../../modules/steam.nix
    ../../modules/fhs-compat.nix
    ../../modules/dotnet-apps.nix
    ../../modules/packages.nix
    ../../modules/recording.nix
    ../../modules/radmin-vpn.nix
  ];

  networking.hostName = "px-nixos";

  system.stateVersion = "26.11";
}
