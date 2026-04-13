#!/bin/bash

DIR="/home/gigabyte/Imagens/Wallpapers"

WALL=$(find "$DIR" -type f \
\( -iname "*.jpg" -o -iname "*.png" -o -iname "*.jpeg" -o -iname "*.webp" -o -iname "*.gif" \) | shuf -n 1)

swww img "$WALL"
