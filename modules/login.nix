{ pkgs, ... }:

{
  services.displayManager.plasma-login-manager.enable = true;
  services.displayManager.defaultSession = "niri";

  services.desktopManager.plasma6 = {
    enable = true;
    enableQt5Integration = false;
  };

  programs.kde-pim.enable = false;
  services.orca.enable = false;
  services.fwupd.enable = false;

  environment.plasma6.excludePackages = with pkgs.kdePackages; [
    aurorae
    plasma-browser-integration
    plasma-workspace-wallpapers
    konsole
    qttools
    ark
    elisa
    gwenview
    okular
    kate
    ktexteditor
    khelpcenter
    dolphin
    baloo-widgets
    dolphin-plugins
    spectacle
    ffmpegthumbs
    krdp
    plasma-keyboard
    qtvirtualkeyboard
    union
    qrca
    discover
  ];

  services.libinput = {
    enable = true;
    touchpad = {
      tapping = true;
      naturalScrolling = true;
      clickMethod = "clickfinger";
      disableWhileTyping = true;
    };
  };

  environment.etc."xdg/kcminputrc".text = ''
    [Libinput][Defaults][Touchpad]
    TapToClick=true
    TapAndDrag=true
    NaturalScroll=true
    ClickMethod=2
    DisableWhileTyping=true

    [Libinput][Defaults][Pointer]
    PointerAccelerationProfile=2
  '';
}
