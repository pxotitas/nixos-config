{ lib, pkgs, ... }:

let
  appimage-run = pkgs.buildFHSEnv (lib.recursiveUpdate pkgs.appimageTools.defaultFhsEnvArgs {
    pname = "appimage-run";
    version = "0";

    targetPkgs = p:
      [ p.appimageTools.appimage-exec ]
      ++ pkgs.appimageTools.defaultFhsEnvArgs.targetPkgs p
      ++ (with p; [
        webkitgtk_6_0
        webkitgtk_4_1
        gtk4
        libadwaita
        libsoup_3
        glib-networking
        gst_all_1.gstreamer
        gst_all_1.gst-plugins-base
        gst_all_1.gst-plugins-good
        gst_all_1.gst-plugins-bad
        libsecret
        libnotify
        ffmpeg
      ]);

    profile = ''
      export GIO_EXTRA_MODULES=/usr/lib/gio/modules
      export GST_PLUGIN_SYSTEM_PATH_1_0=/usr/lib/gstreamer-1.0
    '';

    runScript = "appimage-exec.sh";
    meta.mainProgram = "appimage-run";
  });
in
{
  programs.appimage = {
    enable = true;
    binfmt = true;
    package = appimage-run;
  };

  programs.nix-ld = {
    enable = true;
    libraries = with pkgs; [
      stdenv.cc.cc
      zlib
      glib
      gtk3
      nss
      nspr
      libGL
      libxkbcommon
      wayland
      alsa-lib
      fuse
    ];
  };

  environment.systemPackages = [ pkgs.gearlever ];
}
