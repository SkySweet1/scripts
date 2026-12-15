section .data
    buffer dq 0, 0, 0, 0, 10
    buf_len equ $ - buffer

section .bss
    word1 resb 32

section .text
    global _start

_start:
    mov rax, 0
    mov rdi, 0
    mov rdx, 32
    mov rsi, word1
    syscall

    mov r8, rax

loop_1:
    cmp r8, 0
    jz loop_pop

    movzx rax, BYTE [rsi]
    add rsi, 1

    sub rax, 48
    push rax
    sub r8, 1
    cmp loop_1

loop_pop:
    cmp r8, 32
    jz print

    pop rax
    add rax, 48

    mov [buffer], al
    add buffer, 1
    add r8, 1
    jmp loop_pop

print:
    mov rax, 1
    mov rdi, 1
    mov rdx, buf_len
    mov rsi, buffer
    syscall

finish:
    mov rax, 60
    mov rdi, 0
    syscall