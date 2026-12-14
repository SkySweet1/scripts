; ну я попытался сумму элементов массива через push и pop

section .data
    nums_start:
        incbin "asm23_numbers.txt"
    nums_end:
        nums_len equ nums_end - nums_start

section .text
    global _start

_start:
    mov rbx, 0
    mov r8, 0
    mov rsi, nums_start

loop_1:
    movzx rax, BYTE [rsi]
    sub rax, 48

    add rsi, 1
    push rax
    mov rax, 0

    add r8, 1
    cmp [rsi], 0
    jg loop_1

loop_2:
    pop rax
    add rbx, rax
    mov rax, 0

    sub r8, 1
    cmp r8, 0
    jg loop_2

finish:
    mov rdi, rax
    mov rax, 60
    syscall