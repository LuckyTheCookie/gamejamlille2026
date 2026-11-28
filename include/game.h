/*
** EPITECH PROJECT, 2026
** game.h
** File description:
** game.h
*/

#ifndef GAME_H_
    #define GAME_H_

    #include <CSFML/Graphics.h>
    #include "config.h"
    #include "entity.h"

typedef struct game_s {
    sfRenderWindow *window;
    sfTexture *texture;
    sfSprite *sprite;
    entity_t entities[NB_PLAYERS];
} game_t;

int game_init(game_t *game);
void game_destroy(game_t *game);
void draw_game(game_t const *game);
void game_loop(game_t *game);

sfRenderWindow *window_create(void);

#endif
