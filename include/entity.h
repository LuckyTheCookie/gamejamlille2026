/*
** EPITECH PROJECT, 2026
** entity.h
** File description:
** entity.h
*/

#ifndef ENTITY_H_
    #define ENTITY_H_

    #include <CSFML/Graphics.h>
    #include "config.h"

typedef enum player_id_e {
    PLAYER_BANANA,
    PLAYER_STRAWBERRY,
    NB_PLAYERS
} player_id_t;

typedef enum player_state_e {
    STATE_IDLE,
    STATE_WALKING,
    STATE_JUMPING,
    STATE_FALLING,
    STATE_GLIDING,
    STATE_SLIDING
} player_state_t;

typedef struct entity_s {
    player_id_t id;
    player_state_t state;
    sfTexture *texture;
    sfSprite *sprite;
    sfIntRect rect;
    float speed;
    sfVector2f position;
    sfVector2f velocity;
    sfClock *clock;
} entity_t;

int entity_init(entity_t *entity, player_id_t id,
    sfVector2f const *position, float speed);
void entity_destroy(entity_t *entity);
void entity_update(entity_t *entity);
void entity_draw(entity_t const *entity, sfRenderWindow *window);
void entity_move(entity_t *entity, int direction);

#endif
