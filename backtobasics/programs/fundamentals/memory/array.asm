section .data
    numbers dd 100, 200, 300, 400, 500

section .text
global _start

_start:
    lea rbx, [rel numbers]

    mov eax, [rbx]
    mov ecx, [rbx + 4]
    mov edx, [rbx + 8]
    mov esi, [rbx + 12]
    mov edi, [rbx + 16]

    mov eax, 60
    xor edi, edi
    syscall
