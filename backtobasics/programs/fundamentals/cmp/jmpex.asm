section .text
    global _start

_start:
    mov al, 1

    jmp target

    mov al, 2
    mov al, 3

target:
    mov bl, 9

    mov eax, 60
    xor edi, edi
    syscall
