# Linux System Calls

Now we're approaching an important milestone: communicating directly with the Linux kernel using assembly.

A system call allows your program to request services from the kernel, such as:

- Reading files

- Writing to the terminal

- Creating processes

- Exiting a program

- Network communication

1. The syscall instruction

consider:

```bash
mov rax, 60         ; System call number
mov rdi, 0          ; First argument
syscall             
```

here,

60 is the Linux x86-64 system call number for exit.

0 is the exit status.


2. Linux x86-64 syscall argument registers

Purpose                 Register

System call number	    RAX
Argument 1	            RDI
Argument 2	            RSI
Argument 3          	RDX
Argument 4          	R10
Argument 5          	R8
Argument 6          	R9

Notice something important: the fourth syscall argument uses R10, not RCX.

This differs from the normal function calling convention.


## Three important Linux system calls

Before writing our first syscall program, understand these:

Syscall	    Number	    Purpose

read	    0	        Read data
write	    1	        Write data
exit	    60	        Exit program


**Example: Write text to the terminal**

```bash
section .data
    message db "Hello, RootVector!", 10 
    msg_len equ $ - message                 ; calculate the length of message

section .text
global _start

_start:
    mov rax, 1                  ; linux system write call (1)
    mov rdi, 1                  ; arg 1 standard output (file descriptor)
    mov rsi, message            ; arg 2 message to print
    mov rdx, msg_len            ; arg 3 lenght of message tells how much byte are going to print
    syscall

    mov rax, 60
    xor rdi, rdi
    syscall
```

Write syscall format:

```bash
write(fd, buffer, count);
```

