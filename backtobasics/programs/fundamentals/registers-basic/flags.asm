section .text
    global _start

_start:
    mov al, 5
    sub al, 5

    nop

    mov eax, 60
    xor edi, edi
    syscall
