{ pkgs, ... }:

let
  lock = pkgs.writeShellScript "octopus-lock-wait" ''
    octopus lock
    sleep 1
  '';
  niri = "${pkgs.niri}/bin/niri msg action";
in
{
  home.packages = [ pkgs.swayidle ];

  services.swayidle = {
    enable = true;
    extraArgs = [ "-w" ];
    timeouts = [
      { timeout = 300; command = "octopus lock"; }
      { timeout = 330; command = "${niri} power-off-monitors"; resumeCommand = "${niri} power-on-monitors"; }
      { timeout = 900; command = "systemctl suspend"; }
    ];
    events = {
      before-sleep = "${lock}";
      lock = "octopus lock";
      after-resume = "${niri} power-on-monitors";
    };
  };

  systemd.user.services.swayidle.Service.Environment = [ "PATH=/etc/profiles/per-user/px/bin:/run/current-system/sw/bin" ];
}
