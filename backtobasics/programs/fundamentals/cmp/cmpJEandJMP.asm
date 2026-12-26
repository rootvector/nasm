section .text
    global _start

_start:
    mov al, 10
    mov bl, 5

    cmp al, bl
    je equal

    mov cl, 1
    jmp finish

equal:
    mov cl, 2
    nop
    jmp exit

finish:
    mov dl, 9
    nop
    jmp exit



exit:
    mov eax, 60
    xor edi, edi
    syscall
