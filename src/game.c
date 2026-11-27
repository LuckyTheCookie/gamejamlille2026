/*
** EPITECH PROJECT, 2026
** game.c
** File description:
** game.c
*/

#include "game.h"

void game_init(game_t *game)
{
    game->window = window_create();
    if (game->window == NULL) {
        free(game);
        exit(EXIT_ERROR);
    }
    game->texture = sfTexture_createFromFile(BACKGROUND_PATH, NULL);
    game->sprite = sfSprite_create(game->texture);
}

void draw_game(game_t *game)
{
    sfRenderWindow_clear(game->window, sfBlack);
    sfRenderWindow_drawSprite(game->window, game->sprite, NULL);
    sfRenderWindow_display(game->window);
}
