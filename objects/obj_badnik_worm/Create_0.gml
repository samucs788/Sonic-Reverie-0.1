event_inherited();

enum WormState
{
    HIDDEN,
    EMERGE,
    ATTACK,
    RETREAT,
    COOLDOWN
}

state = WormState.HIDDEN;

badnikdirection = 1;

shoot_count = 0;
shoot_timer = 0;

shoot_delay = room_speed * 0.75;

cooldown_max = room_speed * 4;
cooldown_timer = 0;

surface_y = y;
hidden_y = y + 24;

y = hidden_y;

visible = false;

can_hit = false;