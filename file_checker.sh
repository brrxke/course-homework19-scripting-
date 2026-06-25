#!/bin/bash

path="$1"

if [ -z "$path" ]; then
    echo "Укажи путь к файлу: ./file_checker.sh /путь/к/файлу"
    exit 1
fi

if [ -L "$path" ]; then
    echo "$path — символическая ссылка"
elif [ -d "$path" ]; then
    echo "$path — директория"
elif [ -f "$path" ]; then
    echo "$path — обычный файл"
else
    echo "$path — не существует"
fi
