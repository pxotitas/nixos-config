{ pkgs, ... }:

{
  home.packages = [ (pkgs.callPackage ../pkgs/rustudio.nix { }) ];
}
