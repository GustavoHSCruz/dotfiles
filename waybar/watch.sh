#!/usr/bin/env bash

BASE_BOT_CONF="$HOME/.config/waybar/config.jsonc"
BASE_BOT_STYLE="$HOME/.config/waybar/style.css"

# Função para reiniciar o Waybar
restart_waybar() {
    pkill waybar
    waybar -c "$BASE_BOT_CONF" -s "$BASE_BOT_STYLE" &
    echo "Waybar recarregado em $(date)"
}

# Primeira execução
restart_waybar

# Observa mudanças e reinicia automaticamente
inotifywait -m -e close_write "$BASE_BOT_CONF" "$BASE_BOT_STYLE" | while read -r; do
    restart_waybar
done
