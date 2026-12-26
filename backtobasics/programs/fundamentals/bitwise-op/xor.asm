; logical xor (bitwise xor)
;  al = 10101100
;  bl = 11110000
;-----------------xor
;       01011100            same bit = 0 ,different bit = 1, al = 10 and bl = 11 res = 01

section .text
    global _start

_start:
    mov al, 5
    mov bl, 10
    xor al, bl

    mov eax, 60
    xor edi, edi
    syscall
