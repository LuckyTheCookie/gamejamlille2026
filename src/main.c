/*
** EPITECH PROJECT, 2026
** main.c
** File description:
** main.c
*/

#include "game.h"

int main(void)
{
    game_t game;

    if (game_init(&game) != 0) {
        game_destroy(&game);
        return EXIT_ERROR;
    }
    game_loop(&game);
    game_destroy(&game);
    return 0;
}
