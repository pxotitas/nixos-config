{ pkgs, ... }:

{
  programs.gpu-screen-recorder.enable = true;
  programs.obs-studio.enable = true;

  environment.systemPackages = [ pkgs.gpu-screen-recorder-gtk ];
}
