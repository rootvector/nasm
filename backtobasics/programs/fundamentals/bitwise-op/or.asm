; logical or operation (bitwise or [|])
; AL = 11110000
; BL = 10101010
;---------------- OR
;      11111010

section .text
    global _start

_start:
    mov al, 10
    mov bl, 5
    or al, bl

    mov eax, 60
    xor edi, edi
    syscall
