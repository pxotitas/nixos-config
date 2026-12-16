{ pkgs, ... }:

# mic virtual com supressão de ruído (RNNoise) e EQ de voz, pra qualquer app
{
  services.pipewire = {
    extraLadspaPackages = [ pkgs.rnnoise-plugin ];

    extraConfig.pipewire."99-rnnoise"."context.modules" = [
      {
        name = "libpipewire-module-filter-chain";
        flags = [ "nofail" ];
        args = {
          "node.description" = "Mic Limpo";
          "media.name" = "Mic Limpo";
          "filter.graph" = {
            nodes = [
              {
                type = "builtin";
                name = "graves";
                label = "bq_highpass";
                control = {
                  Freq = 90.0;
                  Q = 0.707;
                };
              }
              {
                type = "ladspa";
                name = "rnnoise";
                plugin = "librnnoise_ladspa";
                label = "noise_suppressor_mono";
                control = {
                  "VAD Threshold (%)" = 50.0;
                  "VAD Grace Period (ms)" = 300;
                  "Retroactive VAD Grace (ms)" = 20;
                };
              }
              {
                type = "builtin";
                name = "abafado";
                label = "bq_peaking";
                control = {
                  Freq = 300.0;
                  Q = 1.0;
                  Gain = -2.5;
                };
              }
              {
                type = "builtin";
                name = "clareza";
                label = "bq_peaking";
                control = {
                  Freq = 3500.0;
                  Q = 0.8;
                  Gain = 3.0;
                };
              }
            ];
            links = [
              {
                output = "graves:Out";
                input = "rnnoise:Input";
              }
              {
                output = "rnnoise:Output";
                input = "abafado:In";
              }
              {
                output = "abafado:Out";
                input = "clareza:In";
              }
            ];
          };
          "audio.rate" = 48000;
          "audio.channels" = 1;
          "audio.position" = [ "MONO" ];
          "capture.props" = {
            "node.name" = "mic_limpo_in";
            "node.passive" = true;
          };
          "playback.props" = {
            "node.name" = "mic_limpo";
            "media.class" = "Audio/Source";
          };
        };
      }
    ];
  };
}
