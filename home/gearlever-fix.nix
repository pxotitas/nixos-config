{ pkgs, ... }:

let
  fix = pkgs.writeShellScript "gearlever-fix" ''
    apps="$HOME/.local/share/applications"
    for desktop in "$apps"/*.desktop; do
      [ -f "$desktop" ] && [ ! -L "$desktop" ] || continue
      grep -q '^X-AppImage-Name=' "$desktop" || continue
      app="$HOME/AppImages/$(basename "$desktop" .desktop).appimage"
      [ -x "$app" ] || continue
      if [ "$(basename "$desktop" .desktop)" = serein ]; then
        ${pkgs.gnused}/bin/sed -i -E -e "s|^TryExec=.*|TryExec=$app|" -e "s|^Exec=.*|Exec=serein %U|" "$desktop"
        continue
      fi
      if [ "$(basename "$desktop" .desktop)" = yapfast ]; then
        grep -q '^StartupWMClass=' "$desktop" || ${pkgs.gnused}/bin/sed -i "/^Exec=/a StartupWMClass=io.github.yapfast.Yapfast" "$desktop"
        ${pkgs.gnused}/bin/sed -i -E -e "s|^TryExec=.*|TryExec=$app|" -e "s|^Exec=.*|Exec=yapfast --open-link %u|" "$desktop"
        continue
      fi
      ${pkgs.gnused}/bin/sed -i -E \
        -e "s|^TryExec=.*|TryExec=$app|" \
        -e "s#^Exec=env DESKTOPINTEGRATION=1 ([^ ]+)( DESKTOPINTEGRATION=1 \1)+#Exec=env DESKTOPINTEGRATION=1 \1#" \
        -e "\#^Exec=.*/AppImages/#! s#^Exec=(env DESKTOPINTEGRATION=1 )?[^ ]+#Exec=env DESKTOPINTEGRATION=1 $app#" \
        "$desktop"
    done
    ${pkgs.desktop-file-utils}/bin/update-desktop-database "$apps" 2>/dev/null || true
  '';
in
{
  systemd.user.services.gearlever-fix = {
    Unit.Description = "corrige Exec/TryExec dos AppImages do Gear Lever";
    Service = {
      Type = "oneshot";
      ExecStartPre = "${pkgs.coreutils}/bin/sleep 1";
      ExecStart = "${fix}";
    };
  };

  systemd.user.paths.gearlever-fix = {
    Unit.Description = "observa ~/.local/share/applications";
    Path = {
      PathChanged = "%h/.local/share/applications";
      Unit = "gearlever-fix.service";
    };
    Install.WantedBy = [ "default.target" ];
  };
}
