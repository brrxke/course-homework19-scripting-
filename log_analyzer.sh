#!/usr/bin/bash

LOG_FILE="server.log"

count_entries() {
    grep -c "$1" "$LOG_FILE"
}

print_stats() {
    echo "=== СТАТИСТИКА ЛОГОВ: $LOG_FILE ==="
    echo "ERROR:   $(count_entries ERROR)"
    echo "WARNING: $(count_entries WARNING)"
    echo "INFO:    $(count_entries INFO)"
    echo "==================================="
}

if [ ! -f "$LOG_FILE" ]; then
    echo "Файл $LOG_FILE не найден"
    exit 1
fi

print_stats
