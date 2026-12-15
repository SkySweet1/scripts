section .data
    n_start:
        incbin "asm23_numbers.txt"
    n_end:
        n_len equ n_end - n_start

    buffer dq 0, 10
    buffer_len equ $ - buffer

section .text
    global _start

_start:
    mov rbx, 0
    mov rsi, n_start
    mov r8, 0

sm_loop:
    cmp rsi, n_end
    jz sb_f

    movzx rax, BYTE [rsi]
    add rsi, 1
    cmp rax, 32
    jz sm_loop

    sub rax, 48
    add rbx, rax
    add r8, 1
    jmp sm_loop

sb_f:
    mov rdx, 0
    mov rax, rbx ; rdx:rax 
    div r8

    add al, 48
    mov BYTE [buffer], al
    mov BYTE [buffer + 1], 10

print:
    mov rax, 1
    mov rdi, 1
    mov rdx, 2
    mov rsi, buffer
    syscall

finish:
    mov rdi, rax
    mov rax, 60
    syscall