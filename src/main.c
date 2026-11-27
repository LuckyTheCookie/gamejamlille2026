/*
** EPITECH PROJECT, 2026
** main.c
** File description:
** main.c
*/

#include "game.h"

int main(void)
{
    sfRenderWindow *window = window_create();

    if (window == NULL)
        return EXIT_ERROR;
    while (sfRenderWindow_isOpen(window)) {
        window_handle_events(window);
        sfRenderWindow_clear(window, sfBlack);
        sfRenderWindow_display(window);
    }
    sfRenderWindow_destroy(window);
    return 0;
}
