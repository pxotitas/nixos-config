{ lib, ... }:

let
  hidden = [
    "org.kde.plasma-systemmonitor"
    "org.kde.kinfocenter"
    "org.kde.kmenuedit"
    "org.kde.kwalletmanager"
    "org.kde.kwalletmanager5"
    "org.kde.drkonqi.coredump.gui"
    "org.kde.merkuro.calendar"
    "org.kde.merkuro.contact"
    "org.kde.merkuro.mail"
    "org.kde.kdeconnect.app"
    "org.kde.plasma-welcome"
    "kde-inotify-survey"
  ];
in
{
  xdg.dataFile = lib.listToAttrs (map (name: {
    name = "applications/${name}.desktop";
    value.text = ''
      [Desktop Entry]
      Type=Application
      Name=${name}
      NoDisplay=true
      Hidden=true
    '';
  }) hidden);
}
