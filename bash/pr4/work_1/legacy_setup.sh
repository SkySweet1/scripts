#!/bin/bash
# имитирует плохую старую программу в которой пароли видно на экране при вводе

read -p "enter system hostname: " hname
read -p "enter admin password: " apass
read -p "confirm admin password: " cpass
# read - чтение ввода
# -p "..." - выводит текст приглашение перед вводом
# ну и слова после них это переменные в которые будет чтото записываться

if [ "$apass" != "$cpass" ]; then 
    echo "error: passwords do not match!";
    exit 1; 
fi
# это лишь цикл проверки чтобы подтвердить введенный пароль и что будет если ввести его неправильно

echo "system $hname configured successfully."
# просто вывод что пароли совпали