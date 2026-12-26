; jump is the ZF flag set to 0

section .text
    global _start

_start:
    mov al, 5
    mov bl, 5

    cmp al, bl              ; compair al and bl
    jz zero                 ; if the ZF register flag set to 1 then jump to zero block

    mov cl, 1               ; set cl to 1
    jmp exit                ; jump to exit block

zero:
    mov cl, 2               ; set cl = 2
    jmp exit

exit:
    mov eax, 60
    xor edi, edi
    syscall
