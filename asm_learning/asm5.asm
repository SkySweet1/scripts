section .data
    num1 dq 20

section .text
    global _start

_start:
    mov rax, 50
    sub rax, 10
    sub rax, [num1]

    mov rdi, rax 
    ; mov работает как копирование - копирует знаение из оного 
    ; регистра в другое при это значение которое было в rax остаеться тем же 
    ; и никуда не пропадает - его просто копируют в rdi
    
    mov rax, 60
    syscall