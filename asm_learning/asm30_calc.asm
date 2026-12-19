; попробуем накидать калькулятор

; прочесть строку в буфер
; обрабока числа (ну перевод в символы)
; ну и потом уже завтра допишу

section .bss
    in_b resb 64
    out_b resb 64
    num1 resw 1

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

    mov bx, 0 ; первое число

obrabotka_1: ; обработка_1
    mov ax, BYTE [rsi]

    cmp ax, 32 ; пробел
    jz skip_1

    cmp ax, '0' ; меньше нуля -> не chislo
    jl znak_f

    cmp ax, '9' ; меньше девяти -> тоже не число
    jg znak_f

    ;---
    ; из текста в число -> -48 -> sub 48

    sub ax, 48
    movzx bx, al
    imul bx, 10

    inc rsi
    jmp obrabotka_1

; ----------------------|
    mov [num1], bx
    inc rsi

    mov bx, 0 ; второе число - надо обнулить

    jmp obrabotka_2


skip_1:
    inc rsi
    jmp obrabotka_1

znak_f:
    mov cl, [rsi] ; знак в cl - короче знак это именно 1 байт а не два и поэтому если написать cx то прочтется 2 байта а не 1
    inc rsi

obrabotka_2:
    mov ax, BYTE [rsi]

    cmp ax, 32 ; пробел
    jz skip_2

    cmp ax, '0' ; меньше нуля -> не chislo
    jl clac

    cmp ax, '9' ; меньше девяти -> тоже не число
    jg clac

    ;---
    ; из текста в число -> -48 -> sub 48

    sub ax, 48
    movzx bx, al
    imul bx, 10

    inc rsi
    jmp obrabotka_2

; ----------------------|

skip_2:
    inc rsi
    jmp obrabotka_2

clac:
    mov ax, [num1]

    cmp cl, '+'
    jz add_f
    cmp cl, '-'
    jz sub_f
    cmp cl, '*'
    jz mul_f
    cmp cl, '/'
    jz div_f

    jmp finish ; если не вто это то return -1




finish:
    mov rax, 60
    mov rdi, 0
    syscall