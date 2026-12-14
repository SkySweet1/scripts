section .data
    nums_start:
        incbin "asm23_numbers.txt"
    nums_end:
        nums_len equ nums_end - nums_start

section .text
    global _start

_start:
    movzx rax, BYTE [nums_start]
    sub rax, 48

    ; превратили текст в число и записали его в rdi

finish:
    mov rdi, rax
    mov rax, 60
    syscall