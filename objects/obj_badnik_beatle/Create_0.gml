event_inherited();

enum BeetleState
{
    HIDDEN,
    EMERGING,
    OPEN,
    CLOSED
}

state = BeetleState.HIDDEN;

visible = false;

start_y = y;

detect_range = 100;

move_speed = 1.5;

timer = 0;