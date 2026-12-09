#!/data/data/com.termux/files/usr/bin/bash
# Простой анализатор auth.log для SOC L1

LOG="${1:-$HOME/auth.log}"

if [ ! -f "$LOG" ]; then
    echo "Файл не найден: $LOG"
    exit 1
fi

echo "=== Неудачные попытки по IP ==="
grep "Failed password" "$LOG" | awk '{print $11}' | sort | uniq -c | sort -nr

echo ""
echo "=== Неудачные попытки по логинам ==="
grep "Failed password" "$LOG" | awk '{print $9}' | sort | uniq -c | sort -nr

echo ""
echo "=== Успешные входы в атакуемые учётки ==="
for user in $(grep "Failed password" "$LOG" | awk '{print $9}' | sort -u); do
    grep "Accepted password for $user " "$LOG" | sed "s/^/[!] /"
done
