section .data
    buffer times 32 db 0
    buf_len equ $ - buffer

    buf_f_zero db ' ', 10
    buf_f_zero_len equ $ - buf_f_zero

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
    mov r9, rax
    mov r10, rax
    mov rdi, buffer

loop_1:
    cmp r8, 0
    jz loop_pop

    movzx rax, BYTE [rsi]
    add rsi, 1

    sub rax, 48
    push rax
    sub r8, 1
    jmp loop_1

loop_pop:
    cmp r9, 0
    jz print

    pop rax
    add rax, 48

    ; mov [buffer], al
    ; add buffer, 1

    mov BYTE [rdi], al
    add rdi, 1

    sub r9, 1
    jmp loop_pop

print:
    mov rax, 1
    mov rdi, 1
    mov rdx, r10
    mov rsi, buffer
    syscall

zero_pointer:
    mov rax, 1
    mov rdi, 1
    mov rdx, buf_f_zero_len
    mov rsi, buf_f_zero
    syscall
    

finish:
    mov rax, 60
    mov rdi, 0
    syscall

; короче
;     ввод символов (типа "354") и превращение их в чисел и потом обратно в текст чтобы вывести