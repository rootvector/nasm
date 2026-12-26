section .text
	global _start

_start:
	mov rax, 0x123456789ABCDEF0
	mov al, 0x11

	mov rax, 60
	xor edi, edi
	syscall
