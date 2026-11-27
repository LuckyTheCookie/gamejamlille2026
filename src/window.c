/*
** EPITECH PROJECT, 2026
** window.c
** File description:
** window.c
*/

#include "game.h"

sfRenderWindow *window_create(void)
{
    sfVideoMode mode = {{WINDOW_WIDTH, WINDOW_HEIGHT}, 32};
    sfRenderWindow *window = sfRenderWindow_create(mode, WINDOW_TITLE,
        sfTitlebar | sfClose, sfWindowed, NULL);

    if (window == NULL)
        return NULL;
    sfRenderWindow_setFramerateLimit(window, 60);
    return window;
}

void window_handle_events(sfRenderWindow *window)
{
    sfEvent event;

    while (sfRenderWindow_pollEvent(window, &event)) {
        if (event.type == sfEvtClosed)
            sfRenderWindow_close(window);
        if (event.type == sfEvtKeyPressed && event.key.code == sfKeyEscape)
            sfRenderWindow_close(window);
    }
}
