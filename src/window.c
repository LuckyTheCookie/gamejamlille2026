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
        sfTitlebar | sfClose | sfResize, sfWindowed, NULL);

    if (window == NULL)
        return NULL;
    sfRenderWindow_setFramerateLimit(window, FRAMERATE);
    return window;
}
