section .data
    ; struct sockaddr_in (16 bytes total)
    sockaddr:
        dw 2                ; sin_family = AF_INET (2)
        dw 0x901f           ; sin_port = 8080 in big-endian (0x1f90 -> 0x901f)
        dd 0                ; sin_addr = 0.0.0.0 (INADDR_ANY)
        dq 0                ; sin_zero (8 bytes padding)

    response db "HTTP/1.1 200 OK", 13, 10
             db "Content-Type: text/html", 13, 10
             db "Connection: close", 13, 10, 13, 10
             db "<h1>Hello from NASM Assembly!</h1>", 10
    res_len equ $ - response

section .bss
    req_buf resb 1024       ; buffer to drain incoming HTTP request

section .text
    global _start

_start:
    ; 1. socket(AF_INET=2, SOCK_STREAM=1, protocol=0)
    mov rax, 41
    mov rdi, 2
    mov rsi, 1
    xor rdx, rdx
    syscall
    mov r12, rax            ; save server socket fd in r12

    ; 2. bind(server_fd, &sockaddr, 16)
    mov rax, 49
    mov rdi, r12
    mov rsi, sockaddr
    mov rdx, 16
    syscall

    ; 3. listen(server_fd, backlog=10)
    mov rax, 50
    mov rdi, r12
    mov rsi, 10
    syscall

accept_loop:
    ; 4. accept(server_fd, NULL, NULL)
    mov rax, 43
    mov rdi, r12
    xor rsi, rsi
    xor rdx, rdx
    syscall
    mov r13, rax            ; save client socket fd in r13

    ; 5. read(client_fd, req_buf, 1024) - read browser request
    xor rax, rax            ; sys_read = 0
    mov rdi, r13
    mov rsi, req_buf
    mov rdx, 1024
    syscall

    ; 6. write(client_fd, response, res_len) - send HTTP response
    mov rax, 1              ; sys_write = 1
    mov rdi, r13
    mov rsi, response
    mov rdx, res_len
    syscall

    ; 7. close(client_fd)
    mov rax, 3              ; sys_close = 3
    mov rdi, r13
    syscall

    jmp accept_loop         ; handle next request

