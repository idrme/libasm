section .text
global ft_strlen

ft_strlen:
        xor rcx, rcx
        jmp myloop

myloop:
    cmp BYTE [rdi + rcx], 0
    je myreturn
    inc rcx
    jmp myloop


myreturn:
    mov rax, rcx
    ret