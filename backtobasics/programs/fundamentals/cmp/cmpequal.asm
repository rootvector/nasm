section .text
    global _start

_start:
    mov al, 10
    mov bl, 10

    cmp al, bl
    je equal

    mov cl, 0

equal:
    mov dl, 1

    mov eax, 60
    xor edi, edi
    syscall
