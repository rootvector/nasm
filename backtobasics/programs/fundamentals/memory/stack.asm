section .text
global _start

_start:
    mov rax, 10
    mov rbx, 20

    push rax
    push rbx

    mov rax, 30

    pop rcx
    pop rdx

    nop

    mov eax, 60
    xor edi, edi
    syscall
