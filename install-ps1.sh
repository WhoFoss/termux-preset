#!/usr/bin/env bash
# Instala o prompt powerline (ps1_powerline) no ~/.bashrc — Termux e distros Linux (bash).
# Idempotente: substitui o bloco anterior entre as marcas e guarda backup em .bashrc.bkp.
set -euo pipefail

RC="${HOME:-}/.bashrc"
if [[ -z ${HOME:-} ]]; then
  echo "ERRO: HOME nao definido" >&2
  exit 1
fi

MARCA_INI='# >>> termux-preset ps1 >>>'
MARCA_FIM='# <<< termux-preset ps1 <<<'

if [[ -d /data/data/com.termux || -n ${TERMUX_VERSION:-} ]]; then
  AMBIENTE="Termux"
else
  AMBIENTE="Linux (bash)"
fi

touch "$RC"
[[ -s $RC ]] && cp "$RC" "$RC.bkp"

if grep -qF "$MARCA_INI" "$RC"; then
  sed -i "/$MARCA_INI/,/$MARCA_FIM/d" "$RC"
fi

cat >> "$RC" <<'PS1EOF'
# >>> termux-preset ps1 >>>
ps1_powerline() {
  NOME="WHOFOSS"; GIT_SUJO=1
  ICONE=$'\uf17c'; SEP=$'\ue0b1'; GIT_ICONE=$'\ue0a0'

  _c() { printf '\001%s\002' "$(tput "$@")"; }
  C_RST=$(_c sgr0);        C_BLD=$(_c bold);        C_FUNDO=$(_c setab 235)
  C_CINZA=$(_c setaf 240); C_BRANCO=$(_c setaf 15)
  C_VERDE=$(_c setaf 2);   C_VERMELHO=$(_c setaf 1)
  C_MAGENTA=$(_c setaf 5); C_AMARELO=$(_c setaf 3)

  _ps1_dir() {
    local d="$PWD"
    if [[ $d == "$HOME" ]]; then
      echo "~"
    elif [[ -n ${PREFIX:-} && $d == "$PREFIX" ]]; then
      echo "@"
    else
      basename "$d"
    fi
  }

  _ps1_git() {
    _PS1_RAMO=""
    local saida ramo
    saida=$(git status --porcelain=v2 --branch --untracked-files=no 2>/dev/null) || return
    ramo=$(sed -n 's/^# branch.head //p' <<<"$saida")
    [[ $ramo == "(detached)" ]] && ramo=$(git rev-parse --short HEAD 2>/dev/null)
    ramo=${ramo//[\$\`\\]/}
    if ((GIT_SUJO)) && grep -qv '^#' <<<"$saida"; then
      _PS1_RAMO="${C_AMARELO}${ramo}*"
    else
      _PS1_RAMO="${C_MAGENTA}${ramo}"
    fi
  }

  _ps1_montar() {
    local rc=$?
    local cor=$C_VERDE esq dir
    ((rc)) && cor=$C_VERMELHO
    dir=$(_ps1_dir)

    esq="${C_FUNDO}${cor}${ICONE} ${C_CINZA}${SEP} ${C_BLD}${C_BRANCO}${NOME} ${C_CINZA}${SEP} ${C_AMARELO}${dir} "

    _ps1_git
    [[ -n $_PS1_RAMO ]] && esq+="${C_CINZA}${SEP} ${C_MAGENTA}${GIT_ICONE} ${_PS1_RAMO} "

    PS1="${esq}${C_RST} "
  }

  PROMPT_COMMAND=_ps1_montar
}

ps1_powerline
# <<< termux-preset ps1 <<<
PS1EOF

if ! bash -n "$RC"; then
  [[ -e $RC.bkp ]] && cp "$RC.bkp" "$RC"
  echo "ERRO: sintaxe invalida apos instalar; backup restaurado de $RC.bkp" >&2
  exit 1
fi

echo "Ambiente: $AMBIENTE"
echo "Prompt powerline instalado em $RC"
echo "Reabra o terminal (ou rode: source ~/.bashrc)"
