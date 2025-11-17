#ifndef MAIN_H

#define MAIN_H

#include <stdio.h>
#include <unistd.h>
#include <string.h>
#include <errno.h>
#include <stdlib.h>

size_t ft_strlen(const char *str);
char *ft_strcpy(char *a, const char *b);
int ft_strcmp(const char *a, const char *b);
ssize_t ft_write(int fd, const void *buf, size_t count);
ssize_t ft_read(int fd, void *buf, size_t count);
char *ft_strdup(const char *s);


#endif

