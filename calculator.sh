#!/usr/bin/bash

add() {
    result=$(echo "$1 + $2" | bc)
    echo "$1 + $2 = $result"
}
subtract() {
    result=$(echo "$1 - $2" | bc)
    echo "$1 - $2 = $result"
}
multiply() {
    result=$(echo "$1 * $2" | bc)
    echo "$1 * $2 = $result"
}
divide() {
    if (($(echo "$2 == 0" | bc))); then
        echo "Ошибка: деление на ноль"
        return
    fi
    result=$(echo "scale=2; $1 / $2" | bc)
    echo "$1 / $2 = $result"
}

while true; do
    echo ""
    echo "=== КАЛЬКУЛЯТОР ==="
    echo "1) Сложение"
    echo "2) Вычитание"
    echo "3) Умножение"
    echo "4) Деление"
    echo "0) Выход"
    echo -n "Выберите операцию: "
    read choice

    case "$choice" in
    0)
        echo "Выход"
        break
        ;;
    1 | 2 | 3 | 4)
        echo -n "Первое число: "
        read a
        echo -n "Второе число: "
        read b
        case "$choice" in
        1) add "$a" "$b" ;;
        2) subtract "$a" "$b" ;;
        3) multiply "$a" "$b" ;;
        4) divide "$a" "$b" ;;
        esac
        ;;
    *) echo "Неверный выбор" ;;
    esac
done
