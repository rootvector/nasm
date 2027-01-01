section .data
    msg db "Hello, rootvector.sec", 10      ; 10 for the new line character
    msg_len equ $ - msg                     ; equal to $ (current instuction) - msg address

section .text
global _start

_start:
    ; write(1, msg, msg_len)
    mov rax, 1
    mov rdi, 1
    lea rsi, [rel msg]
    mov rdx, msg_len
    syscall

    ; exit(0)
    mov rax, 60
    xor rdi, rdi
    syscall
