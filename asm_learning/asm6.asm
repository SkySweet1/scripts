section .data
    num1 dq 4

section .text
    global _start

_start:
    mov rax, 5
    imul rax, 3
    imul rax, [num1]

    ; imul - прото умножение - так же как и сложение и вычитание

    mov rdi, rax
    mov rax, 60
    syscall