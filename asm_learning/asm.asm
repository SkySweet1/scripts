section .data
    str db "12345", 0
    str_len equ $-str 

section .bss
    result resw 1

section .text                     ;секция исполняемого кода
    global  _start

_start:
    mov rbx, str ; str - адресс начала строки
    xor rax, rax

_next:
    movzx cx, byte [rbx] ; прочитать один байт из памяти по адресу в rbx и русширить нулями
    cmp cl, 0            ; сравнить младний байт с нулем
    jz done

    sub cl, '0'          ; ASCII в число
    mul ax, 10           ;   
    add ax, cx
    inc rbx
    jmp done

.done:
    mov [result], ax
    mov ax, 60
    xor rdi, rdi
    syscall




    ; mov al, 16
    ; mov cl, 20
    ; mul cl

    ; mov ax, 60000
    ; mov cx, 45000
    ; mul cx

    ; mov rax, 60
    ; mov rdi, 0

    ; syscall


    ; imul ; sIgn MULtiply
    ;     dest, src
    ; dest = dest*src

    ;     dest, src, const
    ; dest = src*const

    ; mov dx, 0xFF
    ; mov ax, 60
    ; mov cx, 45
    ; imul dx, cx
    ; syscall
