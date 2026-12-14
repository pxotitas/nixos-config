{ ... }:

{
  nix.settings = {
    experimental-features = [ "nix-command" "flakes" ];
    auto-optimise-store = true;
    trusted-users = [ "root" "@wheel" ];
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
