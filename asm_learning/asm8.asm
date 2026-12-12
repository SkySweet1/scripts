section .text
    global _start

_start:
    mov rax, 10
    mov rbx, 10
    mov rcx, 10
    mov rdx, 10

    mov rax, 0
    mov rbx, 0
    mov rcx, 0
    mov rdx, 0

    mov rax, 60
    mov rdi, 0
    syscall

    ; RIP (Instruction Pointer) — это регистр, в котором хранится адрес следующей 
    ; инструкции, которую выполнит процессор
    ; вообщем это указатель на текущий шаг