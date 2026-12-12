section .data
    my_array dq 10, 20, 30, 40

section .text
    global _start

_start:
    mov rax, QWORD [my_array + 8]
    mov rcx, QWORD [my_array + 16]
    mov rbx, QWORD [my_array + 24]

    ; обращаемся к массиву
    ; в памяти он лежит по 8 байт -> что значит что если обратиться к нему + 8 то выведеться второе число и тд
    ; NASM очень строгий и поэтму он просит кодировку (1,2,4,8,...) того что именно будет использоваться, несмотря на то что мы и так используем r_x

    mov rdi, rax
    mov rax, 60
    syscall
