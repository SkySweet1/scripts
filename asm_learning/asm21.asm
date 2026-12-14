section .data
    msgh db 'настикс'
    lenh equ $ - msgh

    msgw db ' соси)', 10
    lenw equ $ - msgw

section .text
    global _start

_start:
    mov rax, 1
    mov rdi, 1
    mov rdx, lenh
    mov rsi, msgh
    syscall
    
    mov rax, 1

    ; значение rax затираеться результатом прошлого вызова, например
    ;     тут я вывел 5 байт => значит в rax будет лежать число 5
    ;     его надо очистить предже тем как снова воспользоваться

    mov rdi, 1 ; тут конечно это
    mov rdx, lenw
    mov rsi, msgw
    syscall

finish:
    mov rax, 60
    mov rdi, 0
    syscall
