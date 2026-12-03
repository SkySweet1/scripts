#!/bin/bash

FILE="gost_test.txt"
HASH_FILE="gost_checksums.txt"

echo "Создаем файл..."
echo "Импортозамещение" > $FILE

# Имя алгоритма зависит от движка, часто это md_gost12_256 или streebog256
ALGO="md_gost12_256"

echo "Считаем исходный хэш..."
openssl dgst -$ALGO $FILE | tee $HASH_FILE

echo -e "\nМеняем один символ..."
echo "Импортозамещение!" > $FILE

echo "Считаем новый хэш (эффект лавины)..."
openssl dgst -$ALGO $FILE

echo -e "\nПроверка целостности (сравнение)..."
# Извлекаем только хэш из старого файла и сравниваем
OLD_HASH=$(awk '{print $2}' $HASH_FILE)
NEW_HASH=$(openssl dgst -$ALGO $FILE | awk '{print $2}')

if [ "$OLD_HASH" == "$NEW_HASH" ]; then
    echo "Целостность подтверждена."
else
    echo "ВНИМАНИЕ: Файл изменен! Хэши не совпадают."
fi