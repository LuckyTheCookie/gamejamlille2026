/*
** EPITECH PROJECT, 2026
** events.c
** File description:
** events.c
*/

#include <CSFML/Graphics.h>
#include "../include/game.h"
#include "../include/entity.h"
#include "../include/events.h"

void window_handle_events(sfRenderWindow *window, entity_t *entity)
{
    sfEvent event;

    while (sfRenderWindow_pollEvent(window, &event)) {
        if (event.type == sfEvtClosed)
            sfRenderWindow_close(window);
        if (event.type == sfEvtKeyPressed && event.key.code == sfKeyEscape)
            sfRenderWindow_close(window);
        if (event.type == sfEvtKeyPressed && event.key.code == sfKeyQ)
            entity_move(entity, -1);
        if (event.type == sfEvtKeyPressed && event.key.code == sfKeyD)
            entity_move(entity, 1);
    }
}
