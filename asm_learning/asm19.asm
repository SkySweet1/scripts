section .data
    buffer db 0, 10

section .text
    global _start

_start:
    mov rax, 327
    mov rdx, 0
    mov rbx, 10
    mov r8, 0

loop_1:
    mov rdx, 0
    div rbx
    push rdx
    add r8, 1
    cmp rax, 0
    jg loop_1

loop_2:
    pop rdx
    add rdx, 48
    mov [buffer], dl

    mov rax, 1
    mov rdx, 1
    mov rdi, 1
    mov rsi, buffer
    syscall

    sub r8, 1
    cmp r8, 0
    jg loop_2

finish:
    mov rax, 60
    mov rdi, 0
    syscall