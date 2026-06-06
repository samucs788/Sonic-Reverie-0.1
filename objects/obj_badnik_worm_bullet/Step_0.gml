event_inherited();

x += lengthdir_x(speed, direction);
y += lengthdir_y(speed, direction);

if (x < -100
|| x > room_width + 100
|| y < -100
|| y > room_height + 100)
{
    instance_destroy();
}