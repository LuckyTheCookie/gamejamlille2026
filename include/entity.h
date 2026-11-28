/*
** EPITECH PROJECT, 2026
** entity.h
** File description:
** entity.h
*/

#ifndef ENTITY_H_
    #define ENTITY_H_

    #include <CSFML/Graphics.h>
    #include "game.h"

int entity_init(entity_t *entity, sfVector2f *position, float speed);
int entity_destroy(entity_t *entity);
int entity_update(entity_t *entity);
int entity_draw(entity_t *entity, sfRenderWindow *window);
int entity_move(entity_t *entity, int direction);

#endif /* !ENTITY_H_ */
