#!/bin/bash

echo "=== Версия OpenSSL ==="
openssl version

echo -e "\n=== Поиск алгоритма Стрибог (ГОСТ Р 34.11-2012) ==="
openssl list -digest-algorithms | grep -i -E "gost|streebog" || echo "Не найдено (требуется движок/провайдер)"

echo -e "\n=== Поиск алгоритма Кузнечик (ГОСТ Р 34.12-2015) ==="
openssl list -cipher-algorithms | grep -i -E "gost|kuznyechik" || echo "Не найдено (требуется движок/провайдер)"