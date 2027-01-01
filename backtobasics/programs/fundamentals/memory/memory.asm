; Program demonstrate the memory addressing

section .data
    number dd 0xA1B2C3D4

section .text
global _start

_start:
    mov eax, [rel number]

    mov eax, 60
    xor edi, edi
    syscall
