{ pkgs, ... }:

{
  # libs do CEF (Atividades) e VA-API pro Discord Phoenix em ~/.local/opt
  programs.nix-ld.libraries = with pkgs; [
    at-spi2-core
    cairo
    cups
    expat
    libgbm
    libva
    pango
    libxcomposite
    libxdamage
    libxfixes
  ];

  # sem isso o padrão do Pulse é um buffer de 2s
  services.pipewire.extraConfig.pipewire-pulse."50-discord-latency"."pulse.rules" = [
    {
      matches = [
        { "application.process.binary" = "discord-phoenix"; }
        { "application.name" = "Discord"; }
      ];
      actions.update-props = {
        "pulse.default.frag" = "960/48000";
        "pulse.default.tlength" = "2880/48000";
      };
    }
  ];
}
