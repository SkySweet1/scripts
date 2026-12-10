section .data
    x: dq 3.14
    y: dq 2.0
    z: dq 0.0

section .text

extern printf
    global  main

main:
    