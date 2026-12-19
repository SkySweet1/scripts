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
    jg finish

    cmp rax, '0'
    jl finish

    sub rax, 48 ; '1' -> 1
    imul rbx, rbx, 10 ; сдвиг старых чисел
    add rbx, rax
    
    jmp operating

skip:
    inc rsi
    jmp operating

; ----------------------|

    mov rdi, out_b
    add rdi, 64

operate_for_print:
    ; rdx:rax

    mov rdx, 0
    mov rax, rbx
    mov rbx, 10

    div rbx
    
    add rdx, 48
    mov BYTE [rdi], dl
    dec rdi
    
    cmp rax, 0
    jnz operate_for_print

print:
    mov rsi, rdi         ; откуда печатать — с первой цифры
    mov rdx, out_b
    add rdx, 33          ; конец буфера
    sub rdx, rdi         ; длина = конец − начало
    mov rax, 1           ; write
    mov rdi, 1           ; stdout
    syscall

finish:
    mov rax, 60
    mov rdi, 0
    syscall