; logical not (bitwise !)
; if al = 1 then !al = 0 inverse 
; suppose 10110011
; then !  01001100

section .text
    global _start

_start:
    mov al, 5
    not al

    mov eax, 60
    xor edi, edi
    syscall
