#!/usr/bin/env bash
URL="${1:-http://127.0.0.1:8080/api/health}"

status=$(curl -sS -o /dev/null -w '%{http_code}' --max-time 5 "$URL" 2>/dev/null)
exit_code=$?

if [[ $exit_code -ne 0 ]]; then
    echo "ERROR: Не удалось подключиться к $URL" >&2
    exit 2
fi

if [[ "$status" == "200" ]]; then
    echo "OK: $URL вернул HTTP $status"
    exit 0
else
    echo "ERROR: $URL вернул HTTP $status" >&2
    exit 1
fi
