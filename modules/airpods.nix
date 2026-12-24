{ pkgs, ... }:

{
  services.pipewire.wireplumber.extraConfig."51-airpods" = {
    # sem HFP/HSP: fone bluetooth nunca vira microfone
    "monitor.bluez.properties"."bluez5.roles" = [ "a2dp_sink" "a2dp_source" ];
    "monitor.bluez.properties"."bluez5.codecs" = [ "aac" "sbc" ];
    "wireplumber.settings"."bluetooth.autoswitch-to-headset-profile" = false;
  };

  environment.systemPackages = [ pkgs.librepods ];
}
