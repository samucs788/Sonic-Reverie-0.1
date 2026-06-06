event_inherited();

switch(state)
{
    //----------------------------------
    // ESCONDIDO
    //----------------------------------
    case WormState.HIDDEN:

        visible = false;
        can_hit = false;
        image_index = 0;

        if (cooldown_timer <= 0)
        {
            if (instance_exists(obj_player))
            {
                if (point_distance(x,y,obj_player.x,obj_player.y) < 200)
                {
                    visible = true;

                    //audio_play_sound(sfx_breaking,1,false);

                    shoot_count = 0;
                    shoot_timer = 0;

                    state = WormState.EMERGE;
                }
            }
        }

    break;

    //----------------------------------
    // SUBINDO
    //----------------------------------
    case WormState.EMERGE:

        can_hit = true;

        image_index = 0;

        if (instance_exists(obj_player))
        {
            if (obj_player.x > x)
                badnikdirection = 1;
            else
                badnikdirection = -1;
        }

        image_xscale = -badnikdirection;

        y -= 4;

        if (y <= surface_y)
        {
            y = surface_y;

            state = WormState.ATTACK;
        }

    break;

    //----------------------------------
    // ATIRANDO
    //----------------------------------
    case WormState.ATTACK:

        can_hit = true;

        image_index = 1;

        if (instance_exists(obj_player))
        {
            if (obj_player.x > x)
                badnikdirection = 1;
            else
                badnikdirection = -1;
        }

        image_xscale = -badnikdirection;

        shoot_timer++;

        if (shoot_timer >= shoot_delay)
        {
            shoot_timer = 0;

            //audio_play_sound(sfx_shoot,1,false);

            var bullet = instance_create_depth(
                x + (badnikdirection * 12),
                y - 8,
                depth,
                obj_badnik_worm_bullet
            );

            bullet.direction = (badnikdirection == 1) ? 0 : 180;
            bullet.speed = 1.2;

            shoot_count++;
        }

        if (shoot_count >= 3)
        {
            state = WormState.RETREAT;
        }

    break;

    //----------------------------------
    // DESCENDO
    //----------------------------------
    case WormState.RETREAT:

        can_hit = false;

        image_index = 0;

        y += 4;

        if (y >= hidden_y)
        {
            y = hidden_y;

            visible = false;

            cooldown_timer = cooldown_max;

            state = WormState.COOLDOWN;
        }

    break;

    //----------------------------------
    // COOLDOWN
    //----------------------------------
    case WormState.COOLDOWN:

        can_hit = false;

        cooldown_timer--;

        if (cooldown_timer <= 0)
        {
            state = WormState.HIDDEN;
        }

    break;
}