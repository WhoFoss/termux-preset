### termux-preset
```bash
bash -c "$(curl -fsSL https://raw.githubusercontent.com/WhoFoss/termux-preset/refs/heads/main/preset.sh)"
```
### Dependências (Opcional)
```bash
bash -c "$(curl -fsSL https://raw.githubusercontent.com/WhoFoss/termux-preset/refs/heads/main/deps.sh)"
```
> Minha preset que uso no Termux. É básica, então não espere muita coisa.

![screenshot do Termux com a preset aplicada](assets/screenshot.jpg)

## Estrutura

- `preset.sh` — baixa e instala os arquivos de configuração (com backup `.bkp`)
- `deps.sh` — instala os pacotes opcionais (`tmux`, `fzf`, `vim`, `neofetch`, …)
- `files/` — configurações organizadas pelo destino (ver `files/README.md`)
- `assets/` — imagens do repositório/screenshot
