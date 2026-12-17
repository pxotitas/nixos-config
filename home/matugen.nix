{ config, pkgs, ... }:

let
  home = config.home.homeDirectory;
in
{
  xdg.configFile."matugen/config.toml".text = ''
    [config]
    source_color_index = 0

    [templates.spotifast]
    input_path = "${./matugen/spotifast.json}"
    output_path = "${home}/.config/spotifast/themes/matugen.json"
    post_hook = "spotifast reload-themes >/dev/null 2>&1 || true"

    [templates.serein]
    input_path = "${./matugen/serein.serein-extension}"
    output_path = "${home}/.local/share/serein-themes/matugen.serein-extension"

    [templates.discord]
    input_path = "${./matugen/discord.theme.css}"
    output_path = "${home}/.local/share/discord-phoenix/sunbird/themes/octopus.theme.css"

    [templates.discord_lut]
    input_path = "${./discord/colors.lua}"
    output_path = "${home}/.local/share/discord-theme/colors.lua"
    post_hook = "${pkgs.lua}/bin/lua ${./discord/lut.lua} ${home}/.local/share/discord-theme/colors.lua ${home}/.local/share/discord-theme/discord.cube"

    [templates.niri]
    input_path = "${./matugen/niri.kdl}"
    output_path = "${home}/.config/niri/matugen.kdl"

    [templates.alacritty]
    input_path = "${./matugen/alacritty.toml}"
    output_path = "${home}/.config/alacritty/matugen.toml"

    [templates.btop]
    input_path = "${./matugen/btop.theme}"
    output_path = "${home}/.config/btop/themes/matugen.theme"
    post_hook = "pkill -USR2 -x btop || true"

    [templates.micro]
    input_path = "${./matugen/micro.micro}"
    output_path = "${home}/.config/micro/colorschemes/matugen.micro"

    [templates.aurora]
    input_path = "${./matugen/aurora.toml}"
    output_path = "${home}/.config/steaminrust/themes/matugen/theme.toml"

    [templates.zed]
    input_path = "${./matugen/zed.json}"
    output_path = "${home}/.config/zed/themes/matugen.json"
  '';

  home.sessionVariables.MICRO_TRUECOLOR = "1";

  programs.micro = {
    enable = true;
    settings.colorscheme = "matugen";
  };
}
