{ ... }:

{
  networking.networkmanager = {
    enable = true;
    wifi.powersave = false;
  };

  services.tailscale.enable = false;

  services.avahi = {
    enable = true;
    nssmdns4 = true;
    openFirewall = true;
  };

  networking.firewall = {
    enable = true;
    allowedTCPPorts = [ 53317 ];
    allowedUDPPorts = [ 53317 ];
  };

  services.openssh.enable = false;
}
