section .text
extern __errno_location

global ft_write

; Le langage C met directement les paramètres dans les registres rdi, rsi..., il suffit d'appeler la fonction
ft_write:
    mov rax, 1
    syscall
    cmp rax, 0
    jl error_to_handle
    ret

error_to_handle:
    neg rax
    mov r8, rax ; Je met le code errno de coté
    call __errno_location wrt ..plt
    ; mov [rax], r8 ; Je met errno avec la valeur r8 a l'emplacement retourné par l'appel (rax)
    mov DWORD [rax], r8d ; conversion vers 32 bits (taille de errno) : remplace linstruction plus haute
    mov rax, -1 ; Valeur de retour de write si erreur
    ret