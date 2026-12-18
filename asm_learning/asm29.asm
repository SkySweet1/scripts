section .data
    matrix_a db 1,2,3,4
    matrix_b db 5,6,7,8
    matrix_siz equ 2

section .bss
    matrix_c resb 4
section .text
    global _start

_start:
    ; c[i, j] = a[i, j] * b[1, j] + a[i, 2] * b[j, 2]

    ; задача: сложить две матрицы и вывести результат в матрицу_с
    mov rcx, 2
    mov rsi, 0

loop_row:
    push rcx
    mov rcx, 2

 loop_cols:
    push rcx
    mov rcx, 2
    mov rdi, 0

  loop_current:
    mov al, [matrix_a + 2*rsi + rdx]
    imul BYTE [matrix_b + 2*rdx + rdi]
    jo overflow
    add BYTE [matrix_c + 2*rsi + rdi], al
    jo overflow

    inc rdi
  loop loop_current
    inc rdi
    pop rcx
 loop loop_cols
   inc rsi
   pop rcx
loop loop_row

overflow:
    mov rax, 60
    mov rdi, 0
    syscall