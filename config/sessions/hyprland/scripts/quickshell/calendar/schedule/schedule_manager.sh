#!/bin/bash

CACHE_DIR="$HOME/.cache/quickshell/schedule"
CACHE_FILE="${CACHE_DIR}/schedule.json"
CACHE_LIMIT=600 # 10 minutos (600 segundos)

UPDATER_SCRIPT="$HOME/.config/hypr/scripts/quickshell/calendar/schedule/get_schedule.py"

mkdir -p "$CACHE_DIR"

trigger_update() {
    # Evita que se lance múltiples veces al mismo tiempo
    if pgrep -f "python3.*get_schedule.py" > /dev/null; then
        return
    fi

    python3 "$UPDATER_SCRIPT" >/dev/null 2>&1 &
}

if [ -f "$CACHE_FILE" ]; then
    cat "$CACHE_FILE"
    
    current_time=$(date +%s)
    file_time=$(stat -c %Y "$CACHE_FILE")
    age=$((current_time - file_time))
    
    if [ "$age" -gt "$CACHE_LIMIT" ]; then
        trigger_update
    fi
else
    echo '{ "header": "Loading...", "lessons": [], "link": "" }'
    trigger_update
fi