#!/bin/bash

# команды для правильной установки контейнера и работы в нем

mkdir -p ~/asm-lab
cd ~/asm-lab

docker run -it --name asm-lab \
  --platform linux/amd64 \
  -v "$(pwd)":/app \
  -w /app \
  ubuntu:22.04 \
  /bin/bash

#   docker run -it --name asm-lab \
#   --platform linux/amd64 \
#   -v "$(pwd)":/app \
#   -w /app \
#   ubuntu:22.04 \
#   /bin/bash
# Unable to find image 'ubuntu:22.04' locally
# 22.04: Pulling from library/ubuntu
# ba082564e660: Pull complete 
# 4725194cdf49: Download complete 
# Digest: sha256:...
# Status: Downloaded newer image for ubuntu:22.04
# root@f88c549d0fd7:/app# 

# --platform linux/amd64 — ключевое отличие, теперь контейнер будет настоящей x86-машиной.
# -v "$(pwd)":/app -w /app — твоя папка на Mac примонтирована в /app, и это рабочая директория. Файлы, которые создашь в /app внутри контейнера, появятся у тебя на Mac в ~/asm-lab.
# ubuntu:22.04 — стабильная версия. latest сейчас может тянуть 24.04, где мелочи могут отличаться

apt update

apt install -y nasm gdb binutils file

# проверка что все втало и арх именно x86-64

uname -m

# должно вывести именно x86_64 - и если вывело aarch64 то контейнер ARM чтото пошло не там и надо пересоздать именно с --platform linux/amd64

nasm -v
gdb --version | head -1

# обе команды должны отработаь и после них контейнер готов к работе

# root@f88c549d0fd7:/app# uname -m
# x86_64
# root@f88c549d0fd7:/app# nasm -v
# NASM version 2.15.05
# root@f88c549d0fd7:/app# gdb --version | head -1
# GNU gdb (Ubuntu 12.1-0ubuntu1~22.04.2) 12.1
# root@f88c549d0fd7:/app# 

# как работать с контейнерами каждый день?

# Закрыть контейнер (внутри него): просто exit. Контейнер остановится, 
# но не удалится — все установленные пакеты сохранятся.

# ну и открыть снова 

docker start asm-lab
docker exec -it asm-lab /bin/bash

# проверить что контейнер жив

docker ps -a | grep asm-lab # статус должен быть up...

# ну и если нужно просто все снести то (чтото сломалось)

docker rm -f asm-lab

# это конкретно для мака - удаленных сервер росетта

ROSETTA_DEBUGSERVER_PORT=1234 ./asm1 & gdb ./asm1

set architecture i386:x86-64
set disassembly-flavor intel
file ./test_data
target remote localhost:1234 # можно еще с другим форматом -> target remote 127.0.0.1:1234
layout asm
layout regs

# создал файл .gdbinti чтобы каждый раз не писать 
# set architecture i386:x86-64
# set disassembly-flavor intel
# target remote 127.0.0.1:1234

а так команды отсаються прежними

ROSETTA_DEBUGSERVER_PORT=1234 ./file & gdb
file ./file # во это уже в gdb

# чтобы во второй раз посмотреть нужно ввести
pkill -f asm