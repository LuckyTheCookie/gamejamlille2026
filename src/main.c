/*
** EPITECH PROJECT, 2026
** main.c
** File description:
** main.c
*/

#include "game.h"
#include "events.h"
#include "entity.h"

int main(void)
{
    game_t *game = malloc(sizeof(game_t));

    if (game == NULL)
        return EXIT_ERROR;
    game_init(game);
    while (sfRenderWindow_isOpen(game->window)) {
        game_loop(game);
    }
    sfRenderWindow_destroy(game->window);
    entity_destroy(game->entity);
    free(game);
    return 0;
}
