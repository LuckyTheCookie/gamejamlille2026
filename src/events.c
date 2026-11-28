/*
** EPITECH PROJECT, 2026
** events.c
** File description:
** events.c
*/

#include "events.h"

void window_handle_events(sfRenderWindow *window, entity_t *entity)
{
    sfEvent event;

    while (sfRenderWindow_pollEvent(window, &event)) {
        if (event.type == sfEvtClosed)
            sfRenderWindow_close(window);
        if (event.type == sfEvtKeyPressed && event.key.code == sfKeyEscape)
            sfRenderWindow_close(window);
        if (event.type == sfEvtKeyPressed
            && event.key.code == BANANA_KEY_LEFT)
            entity_move(entity, -1);
        if (event.type == sfEvtKeyPressed
            && event.key.code == BANANA_KEY_RIGHT)
            entity_move(entity, 1);
    }
}
