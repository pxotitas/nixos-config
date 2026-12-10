{ ... }:

{
  programs.fish = {
    enable = true;
    interactiveShellInit = ''
      set -g fish_greeting
      fastfetch --logo nixos_small
    '';
    functions = {
      codiumnix = ''
        cd /home/px/.config/nixos
        and codium --new-window .
      '';
      zedniri = ''
        cd /home/px/.config/niri
        and zeditor --new config.kdl
      '';
    };
    shellAliases = {
      rebuild = "nh os switch";
      update = "nh os switch --update";
      ll = "ls -lah";
    };
  };

  programs.starship.enable = true;

  programs.alacritty = {
    enable = true;
    settings = {
      general.import = [ "~/.config/alacritty/matugen.toml" ];
      general.live_config_reload = true;
      terminal.shell.program = "fish";
      font.normal.family = "JetBrainsMono Nerd Font";
      font.size = 11;
      window.padding = { x = 10; y = 10; };
    };
  };

  programs.btop = {
    enable = true;
    settings = {
      color_theme = "matugen";
      theme_background = true;
      truecolor = true;
    };
  };
  programs.fzf.enable = true;
  programs.zoxide.enable = true;
}
