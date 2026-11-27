/*
** EPITECH PROJECT, 2026
** main.c
** File description:
** main.c
*/

#include "game.h"
#include "events.h"

int main(void)
{
    game_t *game = malloc(sizeof(game_t));

    if (game == NULL)
        return EXIT_ERROR;
    game->window = window_create();
    if (game->window == NULL) {
        free(game);
        return EXIT_ERROR;
    }
    while (sfRenderWindow_isOpen(game->window)) {
        window_handle_events(game->window);
        sfRenderWindow_clear(game->window, sfBlack);
        sfRenderWindow_display(game->window);
    }
    sfRenderWindow_destroy(game->window);
    free(game);
    return 0;
}
