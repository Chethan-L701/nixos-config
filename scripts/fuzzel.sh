#!/usr/bin/env bash

selection=$1

if [ "$selection" == "search" ]; then
    regex='^https?://[^[:space:]/$.?#][^[:space:]]*$'
    input=$(fuzzel -d -l 0 --placeholder "Search...")
    [[ -z "$input" ]] && exit 0

    if [[ "$input" =~ $regex ]]; then
        zen-beta --new-tab "$input"
    else
        query="${input// /+}"
        zen-beta --new-tab "https://www.google.com/search?q=$query"
    fi
elif [ "$selection" == "windows" ]; then
    listwindows | fuzzel -d | awk -F':' '{print $1}' | awk -F' ' '{print $3}' | xargs niri msg action focus-window --id
elif [ "$selection" == "files" ]; then
    fd --hidden --type file \
      --exclude '.local' --exclude '.cache' --exclude '.git' \
      --exclude 'drive_c' --exclude '.wine' --exclude 'node_modules' \
      --exclude '.venv' --exclude '.npm' --exclude '.java' \
      --exclude '.gradle' --exclude '.build' --exclude 'target' --exclude '.cargo' \
      --exclude 'vendor' --exclude '.openclaw' --exclude '.steam' \
      --exclude '.ssh' --exclude '.gnupg' --exclude '.android' \
      --exclude '.dotnet' --exclude '.mono' --exclude '.antigravity-ide' \
      --exclude '.dotnet' --exclude '.mono' --exclude '.antigravity-ide' \
      --exclude '.vscode' --exclude '*.vim' --exclude '*.log' \
      --exclude 'completions' --exclude '*.bin'| \
      fuzzel -d | \
      xargs -r -I {} xdg-open {}
elif [ "$selection" == "apps" ]; then 
    fuzzel
fi
