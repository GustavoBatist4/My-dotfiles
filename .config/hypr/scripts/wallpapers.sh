#!/usr/bin/env bash

# Pasta dos wallpapers
WALL_DIR="$HOME/Imagens/Wallpapers"

# Escolhe um wallpaper aleatório
WALLPAPER=$(find "$WALL_DIR" -type f | shuf -n 1)

# Arquivo de configuração do hyprpaper
HYPRPAPER_CONF="$HOME/.config/hypr/hyprpaper.conf"

# Limpa o arquivo
> "$HYPRPAPER_CONF"

# Escreve nova configuração
echo "preload = $WALLPAPER" >> "$HYPRPAPER_CONF"
echo "wallpaper = eDP-1,$WALLPAPER" >> "$HYPRPAPER_CONF"
echo "splash = false" >> "$HYPRPAPER_CONF"

# Reinicia o hyprpaper
killall hyprpaper 2>/dev/null
sleep 0.3
hyprpaper &

