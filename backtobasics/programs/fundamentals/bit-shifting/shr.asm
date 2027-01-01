; bit shifting means moving the bits of a binary number to the left or right
; shr  moves every bit to the right by the specified number of position
; AL = 10001010
; shr al, 1         moves a single bit position
; AL = 01001010
; 20 divided by 2 = 10


section .text
    global _start

_start:
    mov al, 20
    shr al, 1

    mov eax, 60
    xor edi, edi
    syscall
