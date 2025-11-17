; aon_runtime.asm
; AON Runtime
; Linux x86-64, ELF format, NASM syntax

global _start

section .data
    msg db "AON Runtime: Starting up execution environment...", 0x0A
    len equ $ - msg

section .text
_start:
    ; write(1, msg, len)
    mov rax, 1          ; syscall: write
    mov rdi, 1          ; fd: stdout
    mov rsi, msg        ; buffer
    mov rdx, len        ; length
    syscall

    ; exit(0)
    mov rax, 60         ; syscall: exit
    xor rdi, rdi        ; status = 0
    syscall
