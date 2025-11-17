#include "main.h"

int main()
{

    // Test de ft_strlen
    printf("\n ---- ft_strlen-------- \n");
    printf("strlen : %zu\n", ft_strlen("Hello")); // 5


    // Test de ft_strcpy    
    printf("\n ---- ft_strcpy-------- \n");
    char test_array_strcpy[100];
    ft_strcpy(test_array_strcpy, "Yoo!"),
    printf("%s\n", test_array_strcpy);
    printf("%s\n", ft_strcpy(test_array_strcpy, "Yes!"));


    // Test de strcmp
    printf("\n ------ ft_strcmp ------ \n");
    printf("strcmp %d\n", ft_strcmp("ab", "ad")); // doit afficher -2
    printf("strcmp %d\n", ft_strcmp("ab", "ab")); // doit afficher 0
    printf("strcmp %d\n", ft_strcmp("ab", "a")); // doit afficher 98


    // Test de ft_write
    printf("\n ------- ft_write ----- \n");
    int retour = ft_write(1, "Hello !", 7);
    printf("\nValeur de retour (7 normalement) : %d\n", retour);
    errno = 0;
    retour = ft_write(150, "Hello !", 7);
    printf("\nValeur de retour (-1 normalement) : %d\n", retour);
    printf("\nValeur de errno : %d\n", errno);


    // Test de ft_read
    printf("\n ------ ft_read ------ \n");
    errno = 0;
    char buffer[100];
    ft_write(1, "Ecrivez la valeur pour read sur le fd 0 : ", ft_strlen("Ecrivez la valeur pour read sur le fd 0 : "));
    retour = ft_read(0, buffer, 100);
    buffer[retour] = 0;
    printf("chaine entree par lutilisateur : %s", buffer);
    retour = ft_write(150, buffer, 7);
    printf("\nValeur de retour (-1 normalement) : %d\n", retour);
    printf("\nValeur de errno : %d\n", errno);


    // Test de ft_strdup
    printf("\n ------ ft_strdup ------ \n");
    char *str = ft_strdup("Une chaine via strdup");
    printf("Chaine obtenue avec strdup : %s", str);
    free(str);

    return 0;
}