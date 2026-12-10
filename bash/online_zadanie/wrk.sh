#!/bin/bash

# Для Вас задана строка

# DETERMINISTIC_LINUX_KERNEL

# Требуется с помощью криптографической библиотеки openssl вычислить 
# хэш-функцию md5 и предоставить ответ, формат ответа - hex-строка (символы 0-9, a-f, 
# слитно, регистр букв нижний, без каких-либо лишних сведений, кроме самого хэша)

echo -n "DETERMINISTIC_LINUX_KERNEL" | openssl md5

# ответ: e89deceb8a318a6b3c5b7c3e65ef23b4

    # online_zadanie git:(main) ✗ chmod +x wrk.sh 
    # ➜  online_zadanie git:(main) ✗ ./wrk.sh
        # MD5(stdin)= e89deceb8a318a6b3c5b7c3e65ef23b4
    # ➜  online_zadanie git:(main) ✗ 