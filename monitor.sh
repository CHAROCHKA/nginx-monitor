#!/bin/bash

echo "🚀 Сторож запущен! Слежу за контейнером nginx-monitor..."

while true
do
    # 1. Получаем статус здоровья контейнера
    STATUS=$(docker inspect --format='{{.State.Health.Status}}' nginx-monitor 2>/dev/null)

    # 2. Проверяем, если статус НЕ healthy ИЛИ контейнер вообще остановился
    if [ "$STATUS" != "healthy" ]; then
        echo "$(date) ⚠️  Статус: $STATUS. Перезапускаю контейнер..."
        docker restart nginx-monitor
        sleep 10  # Даем контейнеру время подняться после перезапуска
    else
        echo "$(date) ✅ Контейнер здоров (статус: $STATUS)"
    fi

    # Ждем 30 секунд до следующей проверки
    sleep 30
done
