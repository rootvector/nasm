section .text
    global _start

_start:
    mov al, 127
    add al, 1
    nop

    mov eax, 60
    mov edi, 0
    syscall

