; попробуем накидать калькулятор

; прочесть строку в буфер
; обрабока числа (ну перевод в символы)
; ну и потом уже завтра допишу

; накида калькулятор - осталось вывести эту какаху
; с этим проблемы имеються

; я пока беззнаковое возьму чтобы научтьмя и пожет потом со знаками попробую
; просто для понимания мне хотябы так поработаь для начала

section .bss
    in_b resb 33 ; буффер исходных чисел (ну текстовых)
    out_b resb 33 ; буффер через который будем выводить
    num1 resw 1

section .text
    global _start

_start:
read:
    mov rax, 0
    mov rdi, 0
    mov rdx, 32 ; оставил под перевод строки
    mov rsi, in_b
    syscall

    mov rsi, in_b ; in_b -> rsi

    mov bx, 0 ; первое число

obrabotka_1: ; обработка_1
    movzx ax, BYTE [rsi]

    cmp ax, 32 ; пробел
    jz skip_1

    cmp ax, '0' ; меньше нуля -> не chislo
    jl znak_f

    cmp ax, '9' ; меньше девяти -> тоже не число
    jg znak_f

    ;---
    ; из текста в число -> -48 -> sub 48

    sub ax, 48
    movzx bx, al
    imul bx, 10

    inc rsi
    jmp obrabotka_1

; ----------------------|

skip_1:
    inc rsi
    jmp obrabotka_1

znak_f:

    ;------ вот иза этого блока проваливался - он стоял под функцией 1-ой обработки и не выполнялся никак
    mov [num1], bx
    inc rsi

    mov bx, 0 ; второе число - надо обнулить
    ;------

    mov cl, [rsi] ; знак в cl - короче знак это именно 1 байт а не два и поэтому если написать cx то прочтется 2 байта а не 1
    inc rsi

obrabotka_2:
    movzx ax, BYTE [rsi]

    cmp ax, 32 ; пробел
    jz skip_2

    cmp ax, '0' ; меньше нуля -> не chislo
    jl clac

    cmp ax, '9' ; меньше девяти -> тоже не число
    jg clac

    ;---
    ; из текста в число -> -48 -> sub 48

    sub ax, 48
    imul bx, 10 
    add bx, ax

    inc rsi
    jmp obrabotka_2

; ----------------------|

skip_2:
    inc rsi
    jmp obrabotka_2

clac:
    mov ax, [num1]

    cmp cl, '+'
    jz add_f
    cmp cl, '-'
    jz sub_f
    cmp cl, '*'
    jz mul_f
    cmp cl, '/'
    jz div_f

    jmp finish ; если не вто это то return -1

    ; ax - первое число
    ; bx - второе

add_f:
    add ax, bx
    jo finish
    jmp perevov_str

sub_f:
    sub ax, bx
    jo finish
    jmp perevov_str

mul_f:
    mul bx
    jo finish
    jmp perevov_str

div_f:
    mov dx, 0 ; dx:ax - dx надо очистить перед операцией
    div bx
    jo finish
    jmp perevov_str

; -----------------------| печать
    mov rdi, out_b
    add rdi, 31 ; с конца потому что div выдает в обратном порядке
    ; буду писать 123 -> dx:ax (3:12) -> (2:1) -> (1:0) - ну и в буфере будет 321 и поэтому с конца надо

    mov bx, 10

perevov_str:
    mov dx, 0 ; снова очистить
    div bx ; dx:ax -> dx

    add dl, 48 ; потомучто остаток от деления на 10 это всегда одна цифра и она помещаетьс в один байт -> младший байт dl
    dec rdi
    mov [rdi], dl

    cmp ax, 0
    jne perevov_str

    ; rdi -> 0

; ↓↓↓↓↓↓↓↓↓↓↓↓↓↓↓↓↓↓↓↓↓↓↓↓↓↓↓↓↓↓↓↓↓↓↓↓↓↓↓↓↓

    ; я конкретно не понимаю что здесь происходит с буффером и как мне вывести число
    ; я прибавил '/n' в конец - я ваще не ало, а у нейронки я не хочу спращшивать покачто
    ; ну очевидно что чтото не так с write но у меня даже догадок нет как правильно вывести это (с этим проблемки имеються)

    mov BYTE [out_b + 32], 10 ; '/n'
    
    mov rax, 1
    mov rdi, 1
    mov rdx, 33 ; вместе со /n
    mov rsi, out_b
    syscall

; ↑↑↑↑↑↑↑↑↑↑↑↑↑↑↑↑↑↑↑↑↑↑↑↑↑↑↑↑↑↑↑↑↑↑↑↑↑↑↑↑↑↑

finish:
    mov rax, 60
    mov rdi, 0
    syscall