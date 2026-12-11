# files

Arquivos de configuração, organizados pelo destino que recebem no Termux:

- `home/` — arquivos da `$HOME` (`.bashrc`, `.nanorc`)
- `etc/` — arquivos do `$PREFIX/etc` (`bash.bashrc`)
- `termux/` — configs do terminal (`termux.properties`, `colors.properties`, `font.ttf`)
- `neofetch/` — tema/imagem do neofetch (`config.conf`, `aesthetic.jpg`, `logo.png`)
- `vim/` — `.vimrc`
- `tmux/` — `tmux.conf`

O `preset.sh` baixa os arquivos dos destinos marcados na tabela dele;
`vim/`, `tmux/` e o `config.conf` do neofetch ainda não são instalados
automaticamente — estão aqui organizados para uso manual.
