#!/bin/bash

KEY="kuz_key.bin"
PLAIN="secret_gost.txt"
CIPHER="secret_gost.enc"
DECRYPTED="secret_gost_dec.txt"

echo "1. Генерация ключа (32 байта)..."
openssl rand -out $KEY 32

echo "2. Создание файла с текстом..."
echo "Импортозамещение в действии" > $PLAIN

# Для openssl enc нужен ключ и IV в HEX-формате
KEY_HEX=$(xxd -p -c 32 $KEY)
# Для Кузнечика (блочный шифр) нужен IV. Берем нулевой.
IV_HEX="0000000000000000" 

echo "3. Шифрование (Кузнечик)..."
# Синтаксис может отличаться в зависимости от движка: -kuznyechik-cbc или -gost89
openssl enc -kuznyechik-cbc -K $KEY_HEX -iv $IV_HEX -in $PLAIN -out $CIPHER

echo "4. Просмотр зашифрованного файла (hexdump):"
hexdump -C $CIPHER | head -n 5

echo "5. Расшифровка правильным ключом..."
openssl enc -d -kuznyechik-cbc -K $KEY_HEX -iv $IV_HEX -in $CIPHER -out $DECRYPTED
echo "Результат: $(cat $DECRYPTED)"

echo "6. Порча 5-го байта ключа (смещение 4)..."
# Записываем один случайный/нулевой байт поверх 5-го байта
printf '\x00' | dd of=$KEY bs=1 seek=4 count=1 conv=notrunc status=none

echo "7. Попытка расшифровки испорченным ключом..."
BAD_KEY_HEX=$(xxd -p -c 32 $KEY)
# Ожидаем либо ошибку bad decrypt, либо мусор на выходе
openssl enc -d -kuznyechik-cbc -K $BAD_KEY_HEX -iv $IV_HEX -in $CIPHER -out bad_decrypt.txt || echo "OpenSSL выдал ошибку расшифровки!"
echo "Результат с плохим ключом:"
cat bad_decrypt.txt | head -n 3