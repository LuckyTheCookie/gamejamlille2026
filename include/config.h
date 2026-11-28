/*
** EPITECH PROJECT, 2026
** config.h
** File description:
** config.h
*/

#ifndef CONFIG_H_
    #define CONFIG_H_

    #define WINDOW_WIDTH 1920
    #define WINDOW_HEIGHT 1080
    #define WINDOW_TITLE "Une bonne paire"
    #define FRAMERATE 60

    #define DT_MAX 0.05f

    #define BACKGROUND_PATH "assets/background.png"
    #define BANANA_PATH "assets/player.png"
    #define STRAWBERRY_PATH "assets/player.png"

    #define FRAME_SIZE 110
    #define NB_FRAMES 3
    #define ANIM_DELAY 0.2f

    #define PLAYER_STEP 10.0f
    #define PLAYER_SPEED 260.0f
    #define BANANA_START_X 200.0f
    #define BANANA_START_Y 800.0f
    #define STRAWBERRY_START_X 1700.0f
    #define STRAWBERRY_START_Y 800.0f

    #define BANANA_KEY_LEFT sfKeyQ
    #define BANANA_KEY_RIGHT sfKeyD
    #define STRAWBERRY_KEY_LEFT sfKeyLeft
    #define STRAWBERRY_KEY_RIGHT sfKeyRight

    #define EXIT_ERROR 84

#endif
