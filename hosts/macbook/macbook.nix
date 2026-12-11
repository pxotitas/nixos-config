{
  config,
  lib,
  pkgs,
  ...
}:

{
  boot.kernelModules = [
    "wl"
    "applesmc"
    "coretemp"
  ];
  boot.extraModulePackages = [
    config.boot.kernelPackages.broadcom_sta
    (config.boot.kernelPackages.callPackage ../../pkgs/sbs-fix.nix { })
  ];
  boot.blacklistedKernelModules = [
    "b43"
    "bcma"
    "ssb"
    "brcmfmac"
    "brcmsmac"
  ];
  nixpkgs.config.allowInsecurePredicate = pkg: lib.hasPrefix "broadcom-sta" (lib.getName pkg);

  hardware.facetimehd.enable = lib.mkDefault false;
  hardware.cpu.intel.updateMicrocode = true;
  hardware.enableRedistributableFirmware = true;

  hardware.graphics = {
    enable = true;
    extraPackages = with pkgs; [
      intel-media-driver
      intel-vaapi-driver
    ];
  };
  environment.sessionVariables.LIBVA_DRIVER_NAME = "i965";

  services.mbpfan = {
    enable = true;
    aggressive = true;
    settings.general = {
      min_fan1_speed = 2000;
      low_temp = 55;
      high_temp = 70;
      max_temp = 100;
      polling_interval = 1;
    };
  };

  services.thermald.enable = lib.mkForce false;

  services.throttled = {
    enable = true;
    extraConfig = ''
      [GENERAL]
      Enabled: True
      Sysfs_Power_Path: /sys/class/power_supply/ADP*/online
      Autoreload: True

      [BATTERY]
      Update_Rate_s: 30
      PL1_Tdp_W: 15
      PL1_Duration_s: 28
      PL2_Tdp_W: 25
      PL2_Duration_S: 0.002
      Trip_Temp_C: 85
      cTDP: 0
      Disable_BDPROCHOT: True

      [AC]
      Update_Rate_s: 5
      PL1_Tdp_W: 25
      PL1_Duration_s: 28
      PL2_Tdp_W: 30
      PL2_Duration_S: 0.002
      Trip_Temp_C: 90
      cTDP: 0
      Disable_BDPROCHOT: True

      [UNDERVOLT.BATTERY]
      CORE: -25
      GPU: 0
      CACHE: -25
      UNCORE: 0
      ANALOGIO: 0

      [UNDERVOLT.AC]
      CORE: -25
      GPU: 0
      CACHE: -25
      UNCORE: 0
      ANALOGIO: 0
    '';
  };

  services.udev.packages = [ pkgs.brightnessctl ];

  boot.extraModprobeConfig = "options hid_apple fnmode=1";

  systemd.services.fn-lock-perms = {
    wantedBy = [ "multi-user.target" ];
    after = [ "systemd-modules-load.service" ];
    serviceConfig.Type = "oneshot";
    script = ''
      p=/sys/module/hid_apple/parameters/fnmode
      [ -e $p ] || ${pkgs.kmod}/bin/modprobe hid_apple
      chgrp input $p
      chmod 664 $p
    '';
  };

  environment.systemPackages = [
    pkgs.msr-tools
    config.boot.kernelPackages.turbostat
  ];
}
