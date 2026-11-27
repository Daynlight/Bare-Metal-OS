section .data
    msg db "Hello, world!", 10    ; string followed by newline (ASCII 10)
    len equ $ - msg               ; byte length computed by NASM

section .text
    global _start

_start:
    ; write(1, msg, len)
    mov rax, 1        ; sys_write
    mov rdi, 1        ; stdout
    mov rsi, msg      ; pointer to string
    mov rdx, len      ; string length
    syscall

    ; exit(0)
    mov rax, 60       ; sys_exit
    xor rdi, rdi      ; status 0
    syscall
