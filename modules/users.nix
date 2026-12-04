{ pkgs, user, ... }:

{
  users.users.${user} = {
    isNormalUser = true;
    description = "Chloe";
    extraGroups = [ "wheel" "networkmanager" "video" "input" "audio" "bluetooth" ];
    shell = pkgs.fish;
  };

  security.sudo.wheelNeedsPassword = true;
}
