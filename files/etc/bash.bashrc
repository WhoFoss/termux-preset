# ==============================
# Prompt (PS1) - Termux WhoFoss
# ==============================
# Define cores e ativa o prompt
ps1_whofoss() {
  # Protege os códigos do tput para o readline
  _c() { printf '\001%s\002' "$(tput "$@")"; }
  C_RST=$(_c sgr0);      C_BLD=$(_c bold)
  C_VERM=$(_c setaf 1);  C_AZUL=$(_c setaf 27)
  C_CINZA=$(_c setaf 245)

  NOME="whofoss"
  ((EUID == 0)) && NOME="root"

  # Monta o prompt a cada comando
  _ps1_montar() {
    local rc=$? seta=$C_AZUL ramo info="" pasta=$PWD partes
    ((EUID == 0 || rc)) && seta=$C_VERM

    # Mantém só as duas últimas pastas
    [[ $PWD == "$HOME"/* ]] && pasta="~${PWD#"$HOME"}"
    [[ $PWD == "$HOME" ]] && pasta=home
    IFS=/ read -ra partes <<<"${pasta#/}"
    ((${#partes[@]} > 2)) && pasta="${partes[-2]}/${partes[-1]}"
    [[ $pasta == com.termux/files ]] && pasta=files
    [[ -n $PREFIX && $PWD == "$PREFIX" ]] && pasta=usr
    pasta=${pasta//[\$\`\\]/}

    ramo=$(git symbolic-ref --short HEAD 2>/dev/null)
    ramo=${ramo//[\$\`\\]/}
    [[ -n $ramo ]] && info="${C_VERM}┉(${C_CINZA}${ramo}${C_VERM})"

    PS1="\n${C_VERM}╭──(${C_BLD}${C_AZUL}${NOME}${C_RST}${C_VERM})${C_AZUL}┉${C_VERM}(${C_AZUL}${pasta}${C_VERM})${info}\n"
    PS1+="${C_VERM}╰─╼${C_BLD}${seta}❱${C_RST} "
  }

  PROMPT_COMMAND=_ps1_montar
}

ps1_whofoss
