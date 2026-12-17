{ config, pkgs, ... }:

# --theme-dev recarrega o tema sozinho quando o matugen salva
let
  home = config.home.homeDirectory;
in
{
  home.packages = [
    (pkgs.writeShellScriptBin "yapfast" ''
      exec env DESKTOPINTEGRATION=1 "${home}/AppImages/yapfast.appimage" \
        --theme-dev "${home}/.local/share/yapfast-theme" "$@"
    '')
  ];
}
