{ config, lib, pkgs, inputs, ... }:

let
  octopus = pkgs.callPackage ../pkgs/octopus.nix { src = inputs.octopus; };
  repo = "${config.xdg.configHome}/octopus";
  link = config.lib.file.mkOutOfStoreSymlink;
  python = pkgs.python3.withPackages (ps: [ ps.python-dateutil ]);
  theme = pkgs.writeShellScriptBin "octopus-theme" ''
    exec "${repo}/scripts/theme.sh" "$@"
  '';
in
{
  home.packages = with pkgs; [
    octopus
    theme
    inputs.matuwall.packages.${pkgs.stdenv.hostPlatform.system}.default
    python
    waybar
    matugen
    awww
    cliphist
    wl-clipboard
    wtype
    playerctl
    cava
    rofi
    fuzzel
    fd
    pulseaudio
    ffmpegthumbnailer
    rclone
    gh
    git
  ];

  home.activation.cloneOctopus = lib.hm.dag.entryAfter [ "writeBoundary" ] ''
    if [ ! -d "${repo}/.git" ]; then
      for i in 1 2 3 4 5 6; do
        ${pkgs.git}/bin/git clone https://github.com/pxotitas/octopus.git "${repo}" && break
        rm -rf "${repo}"
        sleep 5
      done
      [ -d "${repo}/.git" ] || echo "octopus: clone falhou, roda o rebuild de novo com internet"
    fi
  '';

  home.activation.seedOctopusTheme = lib.hm.dag.entryAfter [ "cloneOctopus" ] ''
    mkdir -p "${config.home.homeDirectory}/Imagens/wallpapers"
    if [ -d "${repo}/.git" ] && [ ! -f "${repo}/rofi/theme.rasi" ]; then
      PATH="${pkgs.procps}/bin:$PATH" ${pkgs.matugen}/bin/matugen color hex "#8f6fd6" \
        -m dark -t scheme-tonal-spot -c "${repo}/matugen/config.toml" || true
    fi
  '';

  xdg.configFile."waybar".source = link "${repo}/waybar";
  xdg.cacheFile."octopus/tray-arrow.so".source = "${octopus}/lib/octopus/tray-arrow.so";

  xdg.dataFile."applications/octopus-reminders.desktop".source = "${inputs.octopus}/assets/octopus-reminders.desktop";
  xdg.dataFile."applications/octopus-files.desktop".source = "${inputs.octopus}/assets/octopus-files.desktop";
  xdg.dataFile."dbus-1/services/org.freedesktop.FileManager1.service".text = ''
    [D-BUS Service]
    Name=org.freedesktop.FileManager1
    Exec=${octopus}/bin/octopus files --service
  '';

  xdg.mimeApps = {
    enable = true;
    defaultApplications = {
      "inode/directory" = "octopus-files.desktop";
      "text/html" = "helium-browser.desktop";
      "x-scheme-handler/http" = "helium-browser.desktop";
      "x-scheme-handler/https" = "helium-browser.desktop";
      "x-scheme-handler/about" = "helium-browser.desktop";
      "x-scheme-handler/unknown" = "helium-browser.desktop";
      "x-scheme-handler/claude" = "claude-desktop.desktop";
    };
  };
}
