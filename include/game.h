/*
** EPITECH PROJECT, 2026
** game.h
** File description:
** game.h
*/

#ifndef GAME_H_
    #define GAME_H_

    #include <CSFML/Graphics.h>

    #define WINDOW_WIDTH 1920
    #define WINDOW_HEIGHT 1080
    #define WINDOW_TITLE "Une bonne paire"
    #define EXIT_ERROR 84

typedef struct game_s {
    sfRenderWindow *window;
} game_t;

int game_loop(game_t *game);
sfRenderWindow *window_create(void);

#endif /* !GAME_H_ */
