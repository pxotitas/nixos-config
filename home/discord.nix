{ config, pkgs, ... }:

# recolore o Discord Phoenix na GPU (vkBasalt + LUT do matugen), até o
# Sunbird ter temas na canary
let
  home = config.home.homeDirectory;
in
{
  xdg.configFile."vkBasalt/vkBasalt.conf".text = ''
    effects = lut
    lutFile = "${home}/.local/share/discord-theme/discord.cube"
    toggleKey = Scroll_Lock
    enableOnLaunch = True
  '';

  # liga a camada só no executável do Discord
  xdg.dataFile."vulkan/loader_settings.d/vk_loader_settings.json".text = builtins.toJSON {
    file_format_version = "1.0.0";
    settings = {
      app_keys = [ "${home}/.local/opt/discord-phoenix/bin/discord-phoenix" ];
      layers = [
        {
          name = "VK_LAYER_VKBASALT_post_processing_64";
          path = "${pkgs.vkbasalt}/share/vulkan/implicit_layer.d/vkBasalt.json";
          control = "on";
          treat_as_implicit_manifest = false;
        }
        { control = "unordered_layer_location"; }
      ];
    };
  };
}
