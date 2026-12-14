section .data
    nums_start:
        incbin "asm23_numbers.txt"
    nums_end:
        nums_len equ nums_end - nums_start

section .text
    global _start

_start:
    mov rbx, 0
    mov rsi, nums_start
    mov r8, 0

loop_1:
    cmp rsi, nums_end
    jge loop_pop

    movzx rax, BYTE [rsi]
    add rsi, 1

    cmp rax, 32
    jz loop_1

    sub rax, 48
    push rax
    add r8, 1
    jmp loop_1
    
loop_pop:
    cmp r8, 0
    jz finish

    pop rax
    add rbx, rax

    sub r8, 1
    jmp loop_pop

finish:
    mov rdi, rbx
    mov rax, 60
    syscall