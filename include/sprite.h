/*
** EPITECH PROJECT, 2026
** sprite.h
** File description:
** sprite.h
*/

#ifndef SPRITE_H_
    #define SPRITE_H_

    #include <CSFML/Graphics.h>

sfIntRect create_rect(int posx, int posy, int sizex, int sizey);
void move_rect(sfIntRect *rect, int offset, int max_value);

#endif /* !SPRITE_H_ */
