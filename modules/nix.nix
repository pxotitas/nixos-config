{ ... }:

{
  nix.settings = {
    experimental-features = [ "nix-command" "flakes" ];
    auto-optimise-store = true;
    trusted-users = [ "root" "@wheel" ];
    extra-substituters = [
      "https://octopus.cachix.org"
    ];
    extra-trusted-public-keys = [
      "octopus.cachix.org-1:xweCEDRXdU/iI+xB8PnF8dLWlNG7gt6joFGBUYHRPis="
    ];
  };

  nixpkgs.config.allowUnfree = true;

  programs.nh = {
    enable = true;
    flake = "/home/px/.config/nixos";
    clean = {
      enable = true;
      dates = "weekly";
      extraArgs = "--keep 2";
    };
  };
}
