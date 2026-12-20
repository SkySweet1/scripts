section .bss
    in_b resb 64
    out_b resb 64
    num1 resw 1

section .text
    global _start

_start:
    mov rax, 0
    mov rdi, 0
    mov rdx, 64
    mov rsi, in_b
    syscall

    mov rsi, in_b ; начало
    mov rbx, 0

operating:
    movzx rax, BYTE [rsi]
    inc rsi

    cmp rax, 32 ; пробел
    jz skip

    cmp rax, '9'
    jg next_step

    cmp rax, '0'
    jl next_step ; '\n' меньше '0' поэтому надо прыгать на печать а не на выход
    ; когда мы вводим число то 100-нтно напишем '\n' хочеться нам того или нет

    sub rax, 48 ; '1' -> 1
    imul rbx, rbx, 10 ; сдвиг старых чисел
    add rbx, rax
    
    jmp operating

skip:
    jmp operating ; тут не нужен inc тк в цикле то момента skip есть inc
    ; если бы он было то inc делалось бы два раза

; ----------------------|

next_step:
    mov rdi, out_b
    add rdi, 63 ; для '\n' надо взять поменьше иначе segmentation fault

    mov rax, rbx
    mov r9, 10

operate_for_print:
    ; rdx:rax

    mov rdx, 0

    div r9
    
    add dl, 48 ; цифра в младшей части
    dec rdi
    mov BYTE [rdi], dl
    
    cmp rax, 0
    jne operate_for_print

;----------------------|
    mov BYTE [out_b + 64], 10 ; '\n'

print:
    mov rsi, rdi         ; откуда печатать — с первой цифры
    mov rdx, out_b       ; длинна (64)
    add rdx, 64          ; конец буфера
    sub rdx, rdi         ; длина = конец − начало
    mov rax, 1           ; write
    mov rdi, 1           ; stdout
    syscall

finish:
    mov rax, 60
    mov rdi, 0
    syscall