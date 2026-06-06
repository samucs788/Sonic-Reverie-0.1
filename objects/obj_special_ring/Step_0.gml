y += speed_move * move_dir;

if (y < -64 || y > room_height + 64)
{
    instance_destroy();
}