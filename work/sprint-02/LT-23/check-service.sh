#!/usr/bin/env bash
FILE="/opt/pm01-s2/status.txt"

if [[ -f "$FILE" ]]; then
    echo "OK: Файл $FILE существует."
    if grep -q "unit=LT-23" "$FILE"; then
        echo "OK: Строка unit=LT-23 найдена."
        exit 0
    else
        echo "ERROR: Строка unit=LT-23 не найдена."
        exit 2
    fi
else
    echo "ERROR: Файл $FILE не найден."
    exit 1
fi
