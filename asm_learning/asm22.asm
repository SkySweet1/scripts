section .data
    nums_start:
        incbin "asm22_numbers.txt"
    nums_end:
        nums_len equ nums_end - nums_start

    msg db ' ', 10
    len equ $ - msg

section .text
    global _start

_start:
    mov rax, 1
    mov rdi, 1
    mov rdx, nums_len
    mov rsi, nums_start
    syscall

ending:
    mov rax, 1
    mov rdi, 1
    mov rdx, len
    mov rsi, msg
    syscall

finish:
    mov rax, 60
    mov rdi, 0
    syscall
    