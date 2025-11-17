section .text
extern __errno_location
extern malloc
extern ft_strlen
extern ft_strcpy

global ft_strdup

ft_strdup:
    push rdi ; on met de coté la chaine de caracteres
    call ft_strlen
    inc rax ; on ajoute 1 avant d'appeler malloc pour avoir la taille avec \0
    mov rdi, rax
    call malloc wrt ..plt
    cmp rax, 0
    je error_to_handle ; si malloc a échoué errno a deja ete mis a jour et rax contient null (0): on arrete
    mov rdi, rax ; on met lemplacement mémoire avec malloc en tant que premier argument
    pop rsi ; on retire la chaine de la stack et on la met dans le registre rsi (deuxieme argument)
    call ft_strcpy
    ret ; on retourne rax qui a été modifié par strcpy


error_to_handle: ; pas besoin de gerer la valeur de retour OU errno car malloc met deja a jour rax et errno
    ret