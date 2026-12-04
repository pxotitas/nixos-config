#!/usr/bin/env bash
set -euo pipefail

repo_url="https://github.com/pxotitas/nixos-config.git"
dir="$HOME/.config/nixos"
host="px-nixos"
export NIX_CONFIG="experimental-features = nix-command flakes"

say() { printf '\033[1;35m::\033[0m %s\n' "$*"; }

if [ "$(id -un)" != "px" ]; then
  echo "rode como o usuário px (o flake cria e configura esse usuário)"
  exit 1
fi

if ! command -v git >/dev/null; then
  say "git não encontrado, usando um temporário"
  exec nix shell nixpkgs#git -c bash "$0" "$@"
fi

if [ ! -d "$dir/.git" ]; then
  say "clonando a config em $dir"
  mkdir -p "$(dirname "$dir")"
  git clone "$repo_url" "$dir"
fi
cd "$dir"

if [ -f /etc/nixos/hardware-configuration.nix ]; then
  say "usando o hardware-configuration.nix desta máquina"
  cp /etc/nixos/hardware-configuration.nix hosts/macbook/hardware-configuration.nix
fi

git add -A

say "aplicando o sistema (a primeira vez demora)"
sudo nixos-rebuild switch --flake "$dir#$host"

say "copiando a config do niri"
if [ -e "$HOME/.config/niri/config.kdl" ] && [ ! -L "$HOME/.config/niri/config.kdl" ]; then
  mv "$HOME/.config/niri" "$HOME/.config/niri.bak-$(date +%s)"
fi
mkdir -p "$HOME/.config/niri"
cp -r dotfiles/niri/. "$HOME/.config/niri/"
chmod +x "$HOME/.config/niri/scripts/"*

say "pronto! falta só:"
cat <<'EOF'
  - reiniciar o pc (kernel, módulo da bateria e fn lock)
  - instalar pelo Gear Lever os AppImages em ~/AppImages: helium, serein, thorium
  - escolher um wallpaper (Mod+Shift+W) pra gerar os temas do matugen
  - importar ~/.local/share/serein-themes/matugen.serein-extension no Serein
EOF
