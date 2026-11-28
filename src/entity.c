/*
** EPITECH PROJECT, 2026
** entity.c
** File description:
** entity.c
*/

#include <string.h>
#include "entity.h"
#include "sprite.h"

static char const *const TEXTURE_PATHS[NB_PLAYERS] = {
    [PLAYER_BANANA] = BANANA_PATH,
    [PLAYER_STRAWBERRY] = STRAWBERRY_PATH
};

int entity_init(entity_t *entity, player_id_t id,
    sfVector2f const *position, float speed)
{
    memset(entity, 0, sizeof(entity_t));
    entity->id = id;
    entity->state = STATE_IDLE;
    entity->position = *position;
    entity->speed = speed;
    entity->texture = sfTexture_createFromFile(TEXTURE_PATHS[id], NULL);
    if (entity->texture == NULL)
        return EXIT_ERROR;
    entity->sprite = sfSprite_create(entity->texture);
    if (entity->sprite == NULL)
        return EXIT_ERROR;
    entity->rect = create_rect(0, 0, FRAME_SIZE, FRAME_SIZE);
    sfSprite_setTextureRect(entity->sprite, entity->rect);
    entity->clock = sfClock_create();
    if (entity->clock == NULL)
        return EXIT_ERROR;
    return 0;
}

void entity_destroy(entity_t *entity)
{
    if (entity->sprite != NULL)
        sfSprite_destroy(entity->sprite);
    if (entity->texture != NULL)
        sfTexture_destroy(entity->texture);
    if (entity->clock != NULL)
        sfClock_destroy(entity->clock);
}

void entity_update(entity_t *entity)
{
    sfTime elapsed = sfClock_getElapsedTime(entity->clock);

    if (sfTime_asSeconds(elapsed) < ANIM_DELAY)
        return;
    move_rect(&entity->rect, FRAME_SIZE, FRAME_SIZE * NB_FRAMES);
    sfSprite_setTextureRect(entity->sprite, entity->rect);
    sfClock_restart(entity->clock);
}

void entity_draw(entity_t const *entity, sfRenderWindow *window)
{
    sfSprite_setPosition(entity->sprite, entity->position);
    sfRenderWindow_drawSprite(window, entity->sprite, NULL);
}

void entity_move(entity_t *entity, int direction)
{
    entity_update(entity);
    entity->position.x += direction * entity->speed;
}
