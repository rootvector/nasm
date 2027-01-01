; why does sar exist?
; Because signed integer use the most significant bit as their sing bit in two's complement representaion.
; SAR is useful when performing signed shifts.
;
; before: 10010000
; after:  11001000

; the leftmost bit copies the original sign bit

section .text
    global _start

_start:
    mov al, 0b10010000
    sar al, 1

    mov eax, 60
    xor edi, edi
    syscall
