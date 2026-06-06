enum TitleState
{
    BLACK,
    RING,
    FLASH,
    TITLE
}

state = TitleState.BLACK;

timer = 0;

// ANEL

ring_x = room_width / 2;
ring_y = -200;

ring_target_y = 90;

ring_speed = 4;

// FLASH

flash_alpha = 0;

// FLUTUAÇÃO

float_timer = 0;

// PRESS ANY BUTTON

button_timer = 0;
button_visible = true;

flash_dir = 1;

transitioning = false;

black_fade = 0;