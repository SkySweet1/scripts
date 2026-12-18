; попробуем накидать калькулятор

; прочесть строку в буфер
; обрабока числа (ну перевод в символы)
; ну и потом уже завтра допишу

section .bss
    in_b resb 64
    out_b resb 64

section .text
    global _start

_start:

read:
    mov rax, 1
    mov rdi, 1
    mov rdx, 64
    mov rsi, in_b
    syscall

    mov rsi, in_b ; in_b -> rsi

    mov r8, 0 ; первое число

obrabotka: ; обработка
    mov rax, BYTE [rsi]

    cmp rax, '0' ; не число
    jl skip

    cmp rax, '9' ; тоже не число
    jl skip


finish:
    mov rax, 60
    mov rdi, 0
    syscall