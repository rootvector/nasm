; logical and operation (bitwise and)
;   AL = 00001111   15
;   BL = 00000101    5
;   -------------- AND
;        00000101   5

section .text
    global _start

_start:
    mov al, 15
    mov bl, 5
    and al, bl

    mov eax, 60
    xor edi, edi
    syscall

    
