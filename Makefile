NAME = libasm.a
SRCS = ft_strlen.s ft_strcpy.s ft_strcmp.s ft_write.s ft_read.s ft_strdup.s
OBJS = ${SRCS:.s=.o}

all : ${NAME}

${NAME} : ${OBJS}
	ar rcs -o ${NAME} ${OBJS}

%.o : %.s
	nasm -f elf64 $< -o $@

clean:
	rm -rf ${OBJS}

fclean : clean
	rm -rf ${NAME}
	rm -rf programme

prog : ${NAME}
	gcc -Wall -Werror -Wextra main.c ${NAME} -o programme

re: fclean all