{ pkgs, lib, ... }:

let
  fixed = pkgs.libinput.overrideAttrs (_: rec {
    version = "1.33.1";
    src = pkgs.fetchFromGitLab {
      domain = "gitlab.freedesktop.org";
      owner = "libinput";
      repo = "libinput";
      rev = version;
      hash = "sha256-LwAxnx+/nnWavsEXnmYxHkxHukm/wvupmS5enK2ShaA=";
    };
  });
in
{
  # 1.33.0 derruba o niri no tap-to-click
  system.replaceDependencies.replacements = lib.optional (pkgs.libinput.version == "1.33.0") {
    oldDependency = pkgs.libinput.out;
    newDependency = fixed.out;
  };
}
