section .data
    num1 dq 15 ; define qword <- dq
    num2 dq 25 ; define qword <- dq

    ; почему именно dq?
    ;  потому что регисты тут в 64-х битной системе rax rbx и тд - т е типа qword

section .text
    global _start
_start:
    
    ; dq - это команда для асемблера которая говорит выделить 8 байт памяти и положить туда число
    ; расшифровываеться как Define Quadword (определить четверное слово)

    ; они бывают разные - в NASM есть 4 основные буквы для создания переменных
    ;     db (Define Byte) — 1 байт. (Для 8-битных регистров: al, bl)
    ;     dw (Define Word) — 2 байта. (Для 16-битных: ax, bx)
    ;     dd (Define Doubleword) — 4 байта. (Для 32-битных: eax, ebx)
    ;     dq (Define Quadword) — 8 байт. (Для 64-битных: rax, rbx)

    ; т е 
    ;     db - byte
    ;     dw - word
    ;     dd - dword
    ;     dq - qword

    ; можно сказать это просто размер коробок
