nasm -f elf64 -g -F dwarf first.asm -o first.o
ld -o first first.o
./first
echo $?

# это как надо компилировать код
# https://chromium.googlesource.com/chromiumos/docs/+/master/constants/syscalls.md