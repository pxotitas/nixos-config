{ inputs, pkgs, ... }:

{
  nixpkgs.overlays = [ inputs.radmin-vpn-linux.overlays.default ];

  environment.systemPackages = [ pkgs.radmin-vpn-linux ];
}
