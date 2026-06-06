x += speed_move * move_dir;

if (x < -64 || x > room_width + 64)
{
    instance_destroy();
}