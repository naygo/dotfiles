#!/usr/bin/env bash
# Liga/desliga o teclado interno do notebook (usado com um teclado externo por cima).
# Recusa desligar se não houver outro teclado, para não ficar sem entrada.
INTERNAL="AT Translated Set 2 keyboard"

if ! command -v xinput >/dev/null; then
  notify-send -u critical "Teclado interno" "xinput não instalado (sudo apt install xinput)"
  exit 1
fi

id="$(xinput list --id-only "$INTERNAL" 2>/dev/null | head -n1)"
[ -n "$id" ] || { notify-send "Teclado interno" "dispositivo não encontrado"; exit 1; }

msg() { notify-send -t 1200 -h string:x-dunst-stack-tag:intkbd "Teclado interno" "$1"; }

if xinput list-props "$id" | grep -q 'Device Enabled.*:\s*1'; then
  if ! xinput list --name-only | grep -i 'keyboard' | grep -qv "$INTERNAL"; then
    msg "nenhum teclado externo detectado — mantido ligado"; exit 1
  fi
  xinput disable "$id" && msg "desligado"
else
  xinput enable "$id" && msg "ligado"
fi
