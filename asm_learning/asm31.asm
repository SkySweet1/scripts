section .bss
    in_b resb 64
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

finish:
    mov rax, 60
    mov rdi, 0
    syscall