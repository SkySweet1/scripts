; section .data
;     msg db "hello world", 10
;     msg_len equ $ - msg

; section .text
;     global _start

; _start:
;     mov rax, 1
;     mov rdi, 1
;     mov rsi, msg
;     mov rdx, msg_len

;     syscall

;     mov rax, 60
;     mov rdi, 0

;     syscall

; Это все возможные железные регистры
; rax  rbx  rcx  rdx  rsi  rdi  rbp  rsp
; r8   r9   r10  r11  r12  r13  r14  r15
; 
; nasm -f elf64 -o hello_64.o hello_64.asm
;   -f elf64            формат (-f формат)
;   -o hello_64.o       входной файл (обьектный)
;   hello_64.asm        выходной файл
;
; ld -o hello64 hello64.o
;   ld                  линкер
;   -o hello_64         имя выхода
;   hello_64.o          входной файл (обьектный)
;
;
;
;


mov op1, op2

op1 - reg 8-64
    - mem 8-64

op2 - reg 8-64
    - mem 8-64
    - const

mov rax, 5
mov rax, const
mov rax, [rbx]
; mov [rax], rbx
mov word [rax], bx
movzx rax, byte [rbx] ;MOVe Zero eXpand
movsx rax, byte [rbx] ;MOVe Sign eXpand

mov rax, [rbx+4*rcx+1]р