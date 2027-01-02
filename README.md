# px-nixos

config do nixos (flake + home-manager) do meu macbook air 2017, com niri + [octopus](https://github.com/pxotitas/octopus).

## instalar do zero

num nixos recém-instalado, logada como `px`:

```sh
curl -fsSL https://raw.githubusercontent.com/pxotitas/nixos-config/main/install.sh | bash
```

o script clona a config em `~/.config/nixos`, pega o `hardware-configuration.nix` da máquina, aplica o sistema e copia a config do niri.

## dia a dia

- `rebuild` → aplica a config
- `update` → atualiza o flake.lock e aplica
- `~/.config/niri/config.kdl` é um arquivo normal; a cópia em `dotfiles/niri` é só backup (atualizar com `cp -r ~/.config/niri/{config.kdl,scripts} dotfiles/niri/`)

## estrutura

| caminho | o que é |
|---|---|
| `flake.nix` | entradas: nixpkgs unstable, home-manager, nix-flatpak, matuwall, octopus |
| `hosts/macbook/` | hardware, broadcom, mbpfan, throttled, fnmode, módulo da bateria |
| `modules/` | sistema, um arquivo por parte |
| `home/` | home-manager, um arquivo por parte |
| `home/matugen/` | templates do matugen (niri, alacritty, btop, micro, spotifast, serein) |
| `inputs.octopus` | pacote binário do octopus publicado pelo flake do projeto |
| `pkgs/sbs-fix.nix` | driver `sbs` lendo RelativeStateOfCharge (0x0d) em vez do Absolute (0x0e) |
| `dotfiles/niri/` | backup do config do niri |
| `install.sh` | instalação do zero |

## notas

- cpu sem HWP → intel_pstate passivo → governor `schedutil` (o `powersave` trava em 800 MHz)
- seletor de arquivos do portal vem do gtk (o do gnome delega pro nautilus, que não funciona no niri)
- `gearlever-fix` corrige o `Exec`/`TryExec` dos AppImages integrados pelo gear lever
- serein roda via xwayland pra conseguir ir pra bandeja no niri
