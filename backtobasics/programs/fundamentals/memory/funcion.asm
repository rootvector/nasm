section .text
global _start

_start:
    mov rax, 10

    call my_function

    mov rbx, 20

    nop

    mov eax, 60
    xor edi, edi
    syscall

my_function:
    mov rcx, 30
    ret
