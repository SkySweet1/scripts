section .text
    global _start

_start:
    mov rax, 10

my_loop:
    cmp rax, 20
    jl make_bigger
    jz finish
    jg finish

    jmp my_loop

make_bigger:
    add rax, 5
    jmp my_loop

finish:
    mov rdi, rax
    mov rax, 60
    syscall