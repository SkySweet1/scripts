; программа переводит из положительного в отрицательное число

section .bss
    in_b resb 32
    num1 resw 1

section .text
    global _start

_start:
    mov rax, 0
    mov rdi, 0
    mov rdx, 31
    mov rsi, in_b
    syscall

    mov rsi, in_b

skip_spaces:

    cmp BYTE [rsi], ' '
    jne obr
    
    inc rsi
    jmp skip_spaces

obr:
    mov r9, 0 ; 0 - минус / 1 - плюс

    cmp BYTE [rsi], '-'
    jne put_in
    mov r9, 1 ; это минус

    inc rsi ; пропуск минуса
    jmp put_in

put_in:
    mov bx, 0

put_in_loop:
    movzx ax, BYTE [rsi]

    cmp ax, '0'
    jl done

    cmp ax, '9'
    jg done

    sub ax, 48
    imul bx, 10
    add bx, bx
    inc rsi
    jmp put_in_loop

done:
    cmp r9, 1
    jne save

    ; neg bx — превращает положительное число в отрицательное (двоичное дополнение)
    ; Например, bx = 5 → neg bx → bx = -5 (0xFFFB в 16 бит)

    neg bx

save:
    mov [num1], bx

finish:
    movsx rax, bx ; знаковое расширение
    mov rdi, rax
    mov rax, 60
    syscall