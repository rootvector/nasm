; AL   = 00001101
; Mask = 00000100
;       ----------
; AND  = 00000100
;
; Bit:  7 6 5 4 3 2 1 0
; AL:   0 0 0 0 1 1 0 1
;                   ↑
;                  Bit 2
; The result is nonzero, so bit 2 is set.
;
; TEST performs an AND operation for flags but does not store the result.
; JNZ jumps if the result is nonzero.
;
;


section .text
    global _start

_start:
    mov al, 13
    test al, 4
    jnz bit_is_set          ; jump is res is non zero

bit_is_set:
    mov cl, 0

    mov eax, 60
    xor edi, edi
    syscall
