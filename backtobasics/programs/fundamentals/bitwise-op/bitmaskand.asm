; AL = 10100000
; We want to set bit 2 to 1, without changing the other bits.
; create mask
; mark = 00000100
; perform or operatioin
; 101000000
; 000000100
;------------OR
; 101000100

section .text
    global _start

_start:
    mov al, 0b10100110
    mov bl, 0b11111011

    and al, bl

    mov eax, 60
    xor edi, edi
    syscall
