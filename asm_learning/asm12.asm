section .data
    arr dq 1, 2

section .text
    global _start

_start:
    mov rsi, arr    ; в rsi лежит адресс начала массива
    add rsi, 8      ; потом к адрессу прибавляеться 8 (сьехали на второй елемент массива)
    mov rax, [rsi]  ; ну и в rax попадает второй элемент массива 
    ; [rsi] означает - то что лежит по адрессу в rsi

    mov rdi, rax
    mov rax, 60
    syscall