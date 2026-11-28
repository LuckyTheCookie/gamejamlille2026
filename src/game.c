/*
** EPITECH PROJECT, 2026
** game.c
** File description:
** game.c
*/

#include "game.h"
#include "entity.h"
#include "events.h"

void game_init(game_t *game)
{
    game->window = window_create();
    if (game->window == NULL) {
        free(game);
        exit(EXIT_ERROR);
    }
    game->texture = sfTexture_createFromFile(BACKGROUND_PATH, NULL);
    game->sprite = sfSprite_create(game->texture);
    game->entity = malloc(sizeof(entity_t));
    if (game->entity == NULL) {
        free(game);
        exit(EXIT_ERROR);
    }
    entity_init(game->entity, &(sfVector2f){100, 100}, 10.0f);
}

void draw_game(game_t *game)
{
    sfRenderWindow_clear(game->window, sfBlack);
    sfRenderWindow_drawSprite(game->window, game->sprite, NULL);
    entity_draw(game->entity, game->window);
    sfRenderWindow_display(game->window);
}

void game_loop(game_t *game)
{
    while (sfRenderWindow_isOpen(game->window)) {
        window_handle_events(game->window, game->entity);
        draw_game(game);
    }
}
