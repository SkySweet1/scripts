; section .bss
;     buffer resb 1

section .text   
    global _start

_start:
    mov al, 64
    mov bl, 5
    mul bl

    mov bl, al

    mov al, 1
    mov cl, 1
    mul cl

    add bl, cl

    ; mov rax, 1234

    mov al, bl

; loop_print:
;     cmp al, 0
;     jz finish

;     mov bl, 10
;     mov dl, 0

;     div bl

;     add dl, 48
;     mov BYTE [buffer], dl

;     mov bl, al
    
;     mov rax, 1
;     mov rdi, 1
;     mov rdx, 1
;     mov rsi, buffer
;     syscall

;     mov al, bl

;     jmp loop_print

finish:
    mov rdi, 0
    mov rax, 60
    syscall