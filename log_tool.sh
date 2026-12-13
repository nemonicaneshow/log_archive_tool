#!/bin/bash

set -euo pipefail

echo -e "Скрипт предназначен для работы с логами. Пожалуйста, убедитесь, что у вас есть права на выполнение скрипта и доступ к необходимым файлам логов.\n"

ARCHIVE_DIR=""
SUCCESS=0

cleanup() {
    if [[ "$SUCCESS" -eq 0 && -f ""$SCRIPT_DIR"/$ARCHIVE_DIR" ]]; then
        echo -e "\nСкрипт прерван. Удаляем незавршенный архив "$ARCHIVE_DIR""
        rm -f "$ARCHIVE_DIR"
    fi
}

trap cleanup INT TERM

if [[ $# -ne 1 ]]; then
    echo "Аргумент передан неправильно"
    echo "Использование: log_tool.sh <имя_директории>"
fi

if [[ ! -d $1 ]]; then
    echo "Переданный аргумент не является директорий"
    echo "Использование: log_tool.sh <имя_директории>"
fi

if [[ $(ls -A "$1" | wc -l) -eq 0 ]]; then
    echo "Директория является пустой"
fi

echo "Проверки пройдены успешно. Начинаю архивацию..."

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)/archived"
mkdir -p "$SCRIPT_DIR"

ARCHIVE_DIR="logs_archive_$(date +%Y%m%d-%H%S%M).tar.gz"

tar -czvf ""$SCRIPT_DIR"/$ARCHIVE_DIR" -- "$1"
SUCCESS=1

echo -e "\nАрхив "$ARCHIVE_DIR" успешно создан\nПуть: "$SCRIPT_DIR""