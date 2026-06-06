event_inherited();

enum DrillState
{
    HIDDEN,
    JUMP,
    WALK
}

state = DrillState.HIDDEN;

visible = false;

badnikframe = 1;
badnikdirection = 1;

waittimer = 0;
grounded = false;

move_speed = 0.7;
jump_power = -4.5;

// Ajuste de altura do sprite
ground_offset = 3;
