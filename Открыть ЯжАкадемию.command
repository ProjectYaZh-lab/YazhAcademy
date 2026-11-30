#!/usr/bin/env bash
cd -- "$(dirname -- "$0")" || exit 1
bash ./unix/launcher.sh start
result=$?
if [ "$result" -ne 0 ]; then echo 'Проверьте сообщение об ошибке выше.'; read -r -p 'Нажмите Enter для закрытия...' _ || true; fi
exit "$result"
