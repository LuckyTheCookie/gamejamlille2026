/*
** EPITECH PROJECT, 2026
** sprite.c
** File description:
** sprite.c
*/

#include "sprite.h"

sfIntRect create_rect(int posx, int posy, int sizex, int sizey)
{
    sfIntRect rect;

    rect.position.x = posx;
    rect.position.y = posy;
    rect.size.x = sizex;
    rect.size.y = sizey;
    return rect;
}

void move_rect(sfIntRect *rect, int offset, int max_value)
{
    rect->position.x += offset;
    if (rect->position.x >= max_value)
        rect->position.x = 0;
}
