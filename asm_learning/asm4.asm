section .data
    num1 dq 15
    num2 dq 25

section .text
    global _start

_start:
    mov rax, [num1] ; ну это уже понятно что делает

    add rax, [num2] ; сложение 15 и 25 -> 40 сейчас в rax

    add rax, 5 ; прибавить к rax число 5 (без скобок) -> 40 + 5 -> 45

    ; функция add - синтаксис
    ;     add куда_писать, что_прибавить

    ; mov rax, 60
    ; mov rdi, 0
    ; syscall

    mov rdi, rax
    mov rax, 60
    syscall