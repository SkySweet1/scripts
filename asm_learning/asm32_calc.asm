; калькулятор: читает строку вида "12 + 5" или "12+5", печатает результат

section .bss
    in_b resb 33
    out_b resb 33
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

skip_1:
    cmp BYTE [rsi], 32
    jne obrabotka_1
    inc rsi
    jmp skip_1

    ; пробелы до первой цифры


obrabotka_1: ; обработка_1
    call stroka_to_num ; bx = первое число, rsi -> первый символ после числа

znak_f:
    mov [num1], bx

; пропуск пробелов перед знаком
; rsi НЕ увеличиваем: при вводе без пробелов rsi уже указывает на знак
skip_znak:
    cmp BYTE [rsi], 32
    jne get_znak
    inc rsi
    jmp skip_znak

get_znak:
    mov cl, [rsi] ; знак в cl (1 байт)
    inc rsi ; переходим на символ после знака

; пропуск пробелов перед вторым числом
skip_2:
    cmp BYTE [rsi], 32
    jne obrabotka_2
    inc rsi
    jmp skip_2

obrabotka_2:
    call stroka_to_num ; bx = второе число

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

    jmp finish ; если не то из этого - выход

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
    test bx, bx ; деление на ноль -> выход
    jz finish
    mov dx, 0 ; dx:ax - dx надо очистить перед операцией
    div bx
    jmp perevov_str

; -----------------------| печать
perevov_str: ; поставил выше чем rdi и адес буфера теперь правильный должен быть 
    mov rdi, out_b
    add rdi, 31 ; с конца потому что div выдает в обратном порядке
    ; буду писать 123 -> dx:ax (3:12) -> (2:1) -> (1:0) - ну и в буфере будет 321 и поэтому с конца надо

    mov bx, 10

perevov_loop:
    mov dx, 0 ; снова очистить
    div bx ; dx:ax -> dx

    add dl, 48 ; потомучто остаток от деления на 10 это всегда одна цифра и она помещаетьс в один байт -> младший байт dl
    mov [rdi], dl ; вот тут сначала запись в память
    dec rdi ; и потом уже декремент

    cmp ax, 0
    jne perevov_loop

    inc rdi ; после цикла rdi стоит на 1 левее первой цифры -> вернуться на неё

; --------------------|
    mov BYTE [out_b + 32], 10 ; '\n'

    ; ---| нейрофу

    mov rsi, rdi ; печать с первой цифры, а не с начала буфера
    lea rdx, [out_b + 33]
    sub rdx, rsi ; длина = конец буфера - первая цифра (вместе с '\n')
    mov rax, 1
    mov rdi, 1
    syscall

    ; ---|

    ; короче я так и не разобрался как именно мне напечатать этот вонючий буффер потомучто я непонимаю как он работает
    ; любой обьяснение нейронки мне не помогло и после нескольких неудачных попыток понять как там все устроенно у меня просто сгорело
    ; вообщем конкретно функцию печать написала нейронка


finish:
    mov rax, 60
    mov rdi, 0
    syscall

; ---------------------------| вот функции

stroka_to_num:
    mov bx, 0 ; перое число

stroka_v_num_loop:
    movzx ax, BYTE [rsi]

    cmp ax, '0' ; меньше нуля -> не chislo
    jl stroka_to_num_end

    cmp ax, '9' ; больше девяти -> тоже не число
    jg stroka_to_num_end

    ;---
    ; из текста в число -> -48 -> sub 48

    sub ax, 48
    imul bx, 10 ; сдвиг на разряд 
    add bx, ax

    inc rsi
    jmp stroka_v_num_loop

stroka_to_num_end:
    ret ; обратно на вверх

    ; root@3c60153d511c:/app/limitless/asembly# nasm -f elf64 -g -F dwarf -o asm32_calc.o asm32_calc.asm && ld -o asm32_calc asm32_calc.o && ./asm32_calc
    ; 2 * 2
    ; 4
    ; root@3c60153d511c:/app/limitless/asembly# nasm -f elf64 -g -F dwarf -o asm32_calc.o asm32_calc.asm && ld -o asm32_calc asm32_calc.o && ./asm32_calc
    ; 2 * -2
    ; 0
    ; root@3c60153d511c:/app/limitless/asembly# nasm -f elf64 -g -F dwarf -o asm32_calc.o asm32_calc.asm && ld -o asm32_calc asm32_calc.o && ./asm32_calc
    ; 4 / 4
    ; 1
    ; root@3c60153d511c:/app/limitless/asembly# nasm -f elf64 -g -F dwarf -o asm32_calc.o asm32_calc.asm && ld -o asm32_calc asm32_calc.o && ./asm32_calc
    ; 4 / 3
    ; 1
    ; root@3c60153d511c:/app/limitless/asembly# nasm -f elf64 -g -F dwarf -o asm32_calc.o asm32_calc.asm && ld -o asm32_calc asm32_calc.o && ./asm32_calc
    ; -1 * 1
    ; 65535
    
    ; ну можно покачто под итожить я думаю
    ; число обрабатываеться ив ыводиться
    ; однако если это отрицательное то чуть чуть все ломатся (арифметически и с этим надо работать)
    ; ну а так вроде работает