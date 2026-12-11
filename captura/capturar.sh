#!/usr/bin/env bash
# capturar.sh — roda cada bloco de captura/blocos/*.sh numa bancada nova e grava a saída em captura/saidas/<bloco>.txt.
#
#   bash captura/capturar.sh               # todos os blocos que têm captura
#   bash captura/capturar.sh a5b-corrigir  # só os citados
#
# Bancada = um ~/fundamentos-kit clonado de novo a cada bloco (o a1a é o próprio clone), apagado no fim.
# O HOME fica o real: o claude -p usa o login da assinatura que está nele.
# KIT_LOCAL=<pasta> faz o `git clone https://github.com/linnoff88-dev/formacao-competencia-fundamentos-kit` vir dessa
# pasta (antes do push); sem ela, clona do GitHub de verdade.
# Blocos com claude -p (a2c, a3a, a5b, a6a, a6b) gastam um pouco da assinatura; o texto do modelo muda a cada vez,
# por isso o "pronto quando" deles é a linha OK do checar.py, não a frase do modelo.
set -uo pipefail
C=$(cd "$(dirname "$0")" && pwd)
REPO=https://github.com/linnoff88-dev/formacao-competencia-fundamentos-kit
SEM_CAPTURA="a7c-atalho"     # mexe no ~/.local/bin de verdade e depende do CLI que o aluno criou
alvos=("$@"); [ ${#alvos[@]} -eq 0 ] && alvos=($(cd "$C/blocos" && ls *.sh | sed 's/\.sh$//'))
git_env=(); [ -n "${KIT_LOCAL:-}" ] && git_env=(GIT_CONFIG_COUNT=1 "GIT_CONFIG_KEY_0=url.$KIT_LOCAL.insteadOf" "GIT_CONFIG_VALUE_0=$REPO")
for b in "${alvos[@]}"; do
  case " $SEM_CAPTURA " in *" $b "*) echo "$b: sem captura (declarado)"; continue;; esac
  T=$HOME/fundamentos-kit; rm -rf "$T"
  [ "$b" = a2a-baixar ] || env "${git_env[@]}" git clone -q "$REPO" "$T"
  ( cd /tmp && env "${git_env[@]}" timeout "${CAPTURA_TIMEOUT:-600}" bash "$C/blocos/$b.sh" < /dev/null ) 2>&1 \
    | sed "s#$HOME#~#g; s#127\.0\.0\.1:[0-9]\{2,5\}#127.0.0.1:<porta>#g" > "$C/saidas/$b.txt"
  echo "$b: $(wc -l < "$C/saidas/$b.txt") linhas"
  rm -rf "$T"
done
