section .text
    global _start

_start:
    mov al, 10                  ; al = 5
    mov bl, 5                   ; bl = 5
    
    cmp al, bl                  ; compair al and bl
    jne not_equal               ; jump to not_equal block if al and bl not eual

    mov cl, 1                   ; cl = 1
    jmp finish                  ; jump to finish block

not_equal:
    mov cl, 2                   ; mov cl = 2
    jmp exit                    ; jump to exit block

finish:
    jmp exit

exit:
    mov eax, 60
    xor edi, edi
    syscall
