; bit shifting means moving the bits of a binary number to the left or right
; shl  moves every bit to the left by the specified number of position
; AL = 00001010
; shl al, 1         moves a single bit position
; AL = 00010100
; 
; 20 x 2 = 40
;
; shifting left by one produces the same result as multiplying by 2.

; What happens to the bit that leaves the left side?
; => What happens to the bit that leaves the left side?


section .text
    global _start

_start:
    mov al, 10
    shl al, 1

    mov eax, 60
    xor edi, edi
    syscall
