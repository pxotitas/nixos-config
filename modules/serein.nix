{ pkgs, ... }:

{
  programs.nix-ld.libraries = with pkgs; [
    libpulseaudio
    gst_all_1.gstreamer
    gst_all_1.gst-plugins-base
    webkitgtk_6_0
    gtk4
    libsoup_3
    vulkan-loader
    dbus
    libx11
    libxcursor
    libxi
    libxrandr
    libxcb
  ];
}
