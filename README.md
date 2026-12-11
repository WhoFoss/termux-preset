### termux-preset
```bash
bash -c "$(curl -fsSL https://raw.githubusercontent.com/WhoFoss/termux-preset/refs/heads/main/preset.sh)"
```
### Dependências (Opcional)
```bash
bash -c "$(curl -fsSL https://raw.githubusercontent.com/WhoFoss/termux-preset/refs/heads/main/deps.sh)"
```
> Minha preset que uso no Termux. É básica, então não espere muita coisa.

### Prompt powerline (Termux e distros)
```bash
bash -c "$(curl -fsSL https://raw.githubusercontent.com/WhoFoss/termux-preset/refs/heads/main/install-ps1.sh)"
```
Instala o prompt `WHOFOSS` (diretório curto, branch git e cor pelo exit code)
no `~/.bashrc`, com backup em `~/.bashrc.bkp`. Requer uma fonte Nerd Font
para os ícones ($'\uf17c' etc.).

![screenshot do Termux com a preset aplicada](assets/screenshot.jpg)

## Estrutura

- `preset.sh` — baixa e instala os arquivos de configuração (com backup `.bkp`)
- `install-ps1.sh` — instala o prompt powerline no `~/.bashrc` (Termux e Linux)
- `deps.sh` — instala os pacotes opcionais (`tmux`, `fzf`, `vim`, `neofetch`, …)
- `files/` — configurações organizadas pelo destino (ver `files/README.md`)
- `assets/` — imagens do repositório/screenshot
