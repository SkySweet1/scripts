; хочу пройтисть по массиву_1 столько раз сколько элементов в массиве_2

section .data
    arr_1 db 1, 2, 3
    arr_2 db 1, 2, 3

section .text
    global _start

_start:
    mov rsi, arr_2
    mov rcx, 3
    mov rax, 0

my_loop:
    add rax, 1
    add rsi, 1
    loop my_loop

; -----------------|

    mov rcx, rax
    mov rsi, arr_1
    mov rax, 0

my_loop2:
    movzx rbx, BYTE [rsi] ; читаем именно BYTE
    ; movzx -> положить дополнив нулями

    add rax, rbx
    add rsi, 1
    loop my_loop2

    ; говорим процессору - прочитай только один байт из памяти а потом 
    ; положи его в 64-х битный rax (дополнив нулями)

; -----------------|

    mov rdi, rax
    mov rax, 60
    syscall