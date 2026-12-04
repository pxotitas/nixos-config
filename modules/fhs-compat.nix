{ pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    unicode-emoji
    cldr-annotations
    isocodes
    sound-theme-freedesktop
  ];

  environment.pathsToLink = [
    "/share/unicode"
    "/share/iso-codes"
    "/share/sounds"
  ];

  systemd.tmpfiles.rules = [
    "d /usr/share 0755 root root -"
    "L+ /usr/share/unicode - - - - /run/current-system/sw/share/unicode"
    "L+ /usr/share/iso-codes - - - - /run/current-system/sw/share/iso-codes"
    "L+ /usr/share/sounds - - - - /run/current-system/sw/share/sounds"
  ];
}
