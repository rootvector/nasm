; above or below for signed number
section .text
    global _start

_start:
    mov al, 15
    mov bl, 10
    
    cmp al, bl
    jb below                    ; Jump to below section is al is below than bl

    cmp al, bl
    ja greater

    mov cl, 0
    jmp exit

below:
    mov cl, 1
    jmp exit

greater:
    mov cl, 2
    jmp exit

exit:
    mov eax, 60
    xor edi, edi
    syscall

