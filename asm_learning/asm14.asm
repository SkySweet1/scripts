; вложенный цикл с pop и push
; push - положить в стек (запомнить)
; взять из стека (заполнить (в данном слуае rcx))

section .data
    arr db 1, 2, 3

section .text
    global _start

_start:
    mov rcx, 3
    mov rax, 0

loop_out:
    push rcx
    mov rsi, arr
    mov rcx, 3

loop_in:
    movzx rbx, BYTE [rsi]
    add rax, rbx
    add rsi, 1
    
    loop loop_in

    pop rcx
    loop loop_out

    mov rdi, rax
    mov rax, 60
    syscall