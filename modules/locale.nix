{ ... }:

{
  time.timeZone = "America/Campo_Grande";

  i18n.defaultLocale = "pt_BR.UTF-8";
  i18n.extraLocaleSettings.LC_MESSAGES = "pt_BR.UTF-8";

  console.keyMap = "us-acentos";

  services.xserver.xkb = {
    layout = "us";
    variant = "intl";
  };
}
