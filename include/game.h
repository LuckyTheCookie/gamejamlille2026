/*
** EPITECH PROJECT, 2026
** game.h
** File description:
** game.h
*/

#ifndef GAME_H_
    #define GAME_H_

    #include <CSFML/Graphics.h>

    #define WINDOW_WIDTH 1280
    #define WINDOW_HEIGHT 720
    #define WINDOW_TITLE "Une bonne paire"
    #define EXIT_ERROR 84

sfRenderWindow *window_create(void);
void window_handle_events(sfRenderWindow *window);

#endif /* !GAME_H_ */
