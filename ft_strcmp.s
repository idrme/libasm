section .text
global ft_strcmp

ft_strcmp:
    xor rcx, rcx
    jmp myloop

myloop:
    ; On vérifie si on atteint le 0 dans une des strings
    cmp BYTE[rdi + rcx], 0
    je myreturn; Si la comparaison avec 0 est ok
    cmp BYTE[rsi + rcx], 0
    je myreturn

    ; On vérifie le dernier caractère a chaque iteration
    mov bl, BYTE[rdi + rcx] ; On met dans le registre bl le dernier caractere car une comparaison doit se fair avec un registre au moins
    cmp bl, BYTE [rsi + rcx]
    jne myreturn ; Si les caracteres sont differents

    ; incrementation puis nouvelle iteration
    inc rcx
    jmp myloop

myreturn:
    movzx rax, BYTE[rdi + rcx] ; je dois les mettre dans un registre 64 bits pour pouvoir faire un sub entre 2 64 bits
    movzx r8, BYTE[rsi + rcx] ; pareil : movzx permet de copier une petite valeur (8 bits par ex) dans un registre 64 bits
    sub rax, r8 ; les soustractions ne se font QUE sur registre car meme taille
    ret
    