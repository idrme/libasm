section .text
global ft_strcpy

ft_strcpy:
    xor rcx, rcx
    jmp myloop

myloop:
    cmp BYTE [rsi + rcx], 0
    je myreturn
    mov bl, BYTE [rsi + rcx] ; bl est un registre qui peut stocker 1 octet
    mov BYTE [rdi + rcx], bl ; je deplace le caractere dans l'octet dans la RAM
    inc rcx
    jmp myloop

myreturn:
    mov BYTE [rdi + rcx], 0 ; j'ajoute le \0 a la fin
    mov rax, rdi ; j'indique l'adresse de la chaine destinatoin
    ret