/*
** EPITECH PROJECT, 2026
** game.c
** File description:
** game.c
*/

#include <string.h>
#include "game.h"
#include "events.h"

static sfVector2f const START_POSITIONS[NB_PLAYERS] = {
    [PLAYER_BANANA] = {BANANA_START_X, BANANA_START_Y},
    [PLAYER_STRAWBERRY] = {STRAWBERRY_START_X, STRAWBERRY_START_Y}
};

static int background_init(game_t *game)
{
    game->texture = sfTexture_createFromFile(BACKGROUND_PATH, NULL);
    if (game->texture == NULL)
        return EXIT_ERROR;
    game->sprite = sfSprite_create(game->texture);
    if (game->sprite == NULL)
        return EXIT_ERROR;
    return 0;
}

int game_init(game_t *game)
{
    memset(game, 0, sizeof(game_t));
    game->window = window_create();
    if (game->window == NULL)
        return EXIT_ERROR;
    if (background_init(game) != 0)
        return EXIT_ERROR;
    for (int i = 0; i < NB_PLAYERS; i++)
        if (entity_init(&game->entities[i], i, &START_POSITIONS[i],
            PLAYER_STEP) != 0)
            return EXIT_ERROR;
    return 0;
}

void game_destroy(game_t *game)
{
    for (int i = 0; i < NB_PLAYERS; i++)
        entity_destroy(&game->entities[i]);
    if (game->sprite != NULL)
        sfSprite_destroy(game->sprite);
    if (game->texture != NULL)
        sfTexture_destroy(game->texture);
    if (game->window != NULL)
        sfRenderWindow_destroy(game->window);
}

void draw_game(game_t const *game)
{
    sfRenderWindow_clear(game->window, sfBlack);
    sfRenderWindow_drawSprite(game->window, game->sprite, NULL);
    for (int i = 0; i < NB_PLAYERS; i++)
        entity_draw(&game->entities[i], game->window);
    sfRenderWindow_display(game->window);
}

void game_loop(game_t *game)
{
    while (sfRenderWindow_isOpen(game->window)) {
        window_handle_events(game->window,
            &game->entities[PLAYER_BANANA]);
        draw_game(game);
    }
}
