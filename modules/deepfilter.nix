{ pkgs, ... }:

# mic virtual com supressão de ruído (DeepFilterNet), pra qualquer app
{
  services.pipewire = {
    extraLadspaPackages = [ pkgs.deepfilternet ];

    extraConfig.pipewire."99-deepfilter"."context.modules" = [
      {
        name = "libpipewire-module-filter-chain";
        flags = [ "nofail" ];
        args = {
          "node.description" = "Mic DeepFilter";
          "media.name" = "Mic DeepFilter";
          "filter.graph".nodes = [
            {
              type = "ladspa";
              name = "deepfilter";
              plugin = "libdeep_filter_ladspa";
              label = "deep_filter_mono";
              control."Attenuation Limit (dB)" = 100;
            }
          ];
          "audio.rate" = 48000;
          "audio.channels" = 1;
          "audio.position" = [ "MONO" ];
          "capture.props" = {
            "node.name" = "deepfilter_in";
            "node.passive" = true;
          };
          "playback.props" = {
            "node.name" = "deepfilter_mic";
            "media.class" = "Audio/Source";
          };
        };
      }
    ];
  };
}
