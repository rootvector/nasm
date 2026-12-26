section .text
    global _start

_start:
    mov al, 255
    add al, 1

    nop

    mov eax, 60
    mov edi, 0
    syscall

