#!/bin/bash
# Bateria: mostra ⚡ quando está carregando. Clique: notificação com detalhes.
# Sem bateria (PC de mesa): não imprime nada, e o dwmblocks esconde o bloco.
for bat in /sys/class/power_supply/BAT*; do [ -d "$bat" ] && break; done
[ -d "$bat" ] || exit 0
capacity=$(cat "$bat/capacity")
status=$(cat "$bat/status")

[ "$BLOCK_BUTTON" = 1 ] && notify-send "Bateria" "$status — $capacity%"

case $status in
	Charging) echo "⚡$capacity%" ;;
	*)        echo "$capacity%" ;;
esac
