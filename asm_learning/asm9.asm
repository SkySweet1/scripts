; Дано (в секции .data):
; Три переменные типа dq (8 байт):

; A = 20
; B = 4
; C = 10
; Что нужно сделать (в секции .text):

; Загрузить число A в регистр rax.
; Прибавить к rax число B.
; Умножить результат в rax на число C.
; Разделить результат в rax на число B.
; Положить финальный ответ из rax в rdi (для кода возврата).
; Завершить программу (rax = 60, syscall).

section .data
    A dq 20
    B dq 4
    C dq 10

section .text
    global _start

_start:
    mov rax, [A]
    add rax, [B]
    imul rax, [C]

    mov rdx, 0
    mov rbx, [B]
    div rbx

    mov rdi, rax
    mov rax, 60
    syscall

    ; ответ: 60 в rdi