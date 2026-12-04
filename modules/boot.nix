{ pkgs, ... }:

{
  boot.loader.systemd-boot = {
    enable = true;
    configurationLimit = 10;
  };
  boot.loader.efi.canTouchEfiVariables = true;

  boot.kernelPackages = pkgs.linuxPackages;
  boot.kernelParams = [ "nowatchdog" "loglevel=3" ];

  boot.plymouth.enable = false;

  zramSwap = {
    enable = true;
    memoryPercent = 50;
  };
}
