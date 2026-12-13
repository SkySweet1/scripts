; складывай числа массива пока не получиться сумма их елементов (1000)

section .data
    arr dd 100, 200, 300, 400

section .text
    global _start

_start:
    mov rsi, arr
    mov rax, 0

loop_1:
    cmp rax, 1000
    jl make_bigger
    jz finish

    jmp loop_1

make_bigger:
    movzx rbx, DWORD [rsi]
    add rax, rbx
    add rsi, 4

    jmp loop_1

finish:
    mov rdi, rax
    mov rax, 60
    syscall