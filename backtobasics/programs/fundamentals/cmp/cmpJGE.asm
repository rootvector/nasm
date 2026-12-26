; jump if greater or equal JGE

section .text
    global _start                   ; set the execution point to _start block

_start:
    mov al, 10
    mov bl, 10

    cmp al, bl
    jge eql_or_greater              ; jump to eql_or_greater block

    mov cl, 1
    jmp exit

eql_or_greater:
    mov cl, 2
    jmp exit

exit:
    mov eax, 60
    xor edi, edi
    syscall
