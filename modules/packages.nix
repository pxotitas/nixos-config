{ pkgs, ... }:

{
  programs.git.enable = true;
  programs.fish.enable = true;
  programs.dconf.enable = true;

  environment.systemPackages = with pkgs; [
    micro
    fastfetch
    fetch
    xdg-utils
    wget
    curl
    unzip
    zip
    file
    pciutils
    usbutils
    lm_sensors
    libinput
    brightnessctl
    nodejs
  ];
}
