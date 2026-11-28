/*
** EPITECH PROJECT, 2026
** entity.c
** File description:
** entity.c
*/

#include "game.h"
#include "sprite.h"

int entity_init(entity_t *entity, sfVector2f *position, float speed)
{
    entity->texture = sfTexture_createFromFile(PLAYER_PATH, NULL);
    if (!entity->texture)
        return EXIT_ERROR;
    entity->sprite = sfSprite_create(entity->texture);
    if (!entity->sprite)
        return EXIT_ERROR;
    sfSprite_setTexture(entity->sprite, entity->texture, 1);
    entity->rect = create_rect(0, 0, 110, 110);
    sfSprite_setTextureRect(entity->sprite, entity->rect);
    entity->position = *position;
    entity->speed = speed;
    entity->clock = sfClock_create();
    if (!entity->clock)
        return EXIT_ERROR;
    return 0;
}

int entity_destroy(entity_t *entity)
{
    if (entity->texture)
        sfTexture_destroy(entity->texture);
    if (entity->sprite)
        sfSprite_destroy(entity->sprite);
    if (entity->clock)
        sfClock_destroy(entity->clock);
    return 0;
}

int entity_update(entity_t *entity)
{
    sfTime elapsed = sfClock_getElapsedTime(entity->clock);
    float seconds = sfTime_asSeconds(elapsed);

    if (seconds >= 0.2f) {
        move_rect(&entity->rect, 110, 330);
        sfSprite_setTextureRect(entity->sprite, entity->rect);
        sfClock_restart(entity->clock);
    }
    return 0;
}

int entity_draw(entity_t *entity, sfRenderWindow *window)
{
    sfSprite_setPosition(entity->sprite, entity->position);
    sfRenderWindow_drawSprite(window, entity->sprite, NULL);
    return 0;
}

int entity_move(entity_t *entity, int direction)
{
    entity_update(entity);
    entity->position.x += direction * entity->speed;
    return 0;
}
