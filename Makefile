##
## EPITECH PROJECT, 2026
## Makefile
## File description:
## Makefile
##

NAME = bonne_paire

SRC = src/main.c \
      src/window.c \
      src/events.c \
      src/game.c \
      src/entity.c \
      src/sprite.c

OBJ = $(SRC:.c=.o)

CC = gcc
CFLAGS = -Wall -Wextra -Iinclude
LDLIBS = -lcsfml-graphics -lcsfml-window -lcsfml-system

all: $(NAME)

$(NAME): $(OBJ)
	$(CC) -o $(NAME) $(OBJ) $(LDLIBS)

$(OBJ): $(wildcard include/*.h)

clean:
	$(RM) $(OBJ)

fclean: clean
	$(RM) $(NAME)

re: fclean
	$(MAKE) all

.PHONY: all clean fclean re
