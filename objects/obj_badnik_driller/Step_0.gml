event_inherited();

switch(state)
{
    //----------------------------------
    // ESCONDIDO
    //----------------------------------
    case DrillState.HIDDEN:

        image_speed = 0;
        image_index = 0;

        if (instance_exists(obj_player))
        {
            if (point_distance(x, y, obj_player.x, obj_player.y) < 200)
            {
                visible = true;

                if (obj_player.x > x)
                    badnikdirection = 1;
                else
                    badnikdirection = -1;

                image_xscale = -badnikdirection;

                audio_play_sound(sfx_breaking, 1, false);

                y_speed = jump_power;

                grounded = false;

                state = DrillState.JUMP;
            }
        }

    break;

    //----------------------------------
    // SALTO
    //----------------------------------
    case DrillState.JUMP:

        x += badnikdirection * move_speed;

        y_speed += 0.21875;
        y += y_speed;

        image_index = 4;

        image_xscale = -badnikdirection;

        if (collision_line_check(0,16,,,true))
        {
            while(collision_line_check(0,16,,,true))
            {
                y -= 1;
            }

            y -= ground_offset;

            y_speed = 0;
            grounded = true;

            badnikframe = 1;
            image_index = 1;

            state = DrillState.WALK;
        }

    break;

    //----------------------------------
    // ANDAR
    //----------------------------------
    case DrillState.WALK:

        // Segue Sonic
        if (instance_exists(obj_player))
        {
            if (obj_player.x > x)
                badnikdirection = 1;
            else
                badnikdirection = -1;
        }

        image_xscale = -badnikdirection;

        // Só anda se houver chão
        if (collision_line_check(badnikdirection * 8, 32,,, true))
        {
            x += badnikdirection * move_speed;
        }

        //----------------------------------
        // Animação 1,2,3
        //----------------------------------

        badnikframe += 0.20;

        if (badnikframe >= 3)
            badnikframe = 0;

        image_index = floor(badnikframe);

        //----------------------------------
        // Sistema de chão da Harmony
        //----------------------------------

        while(collision_line_check(0,16,,,true))
        {
            y_speed = 0;
            grounded = true;
            y -= 1;
        }

        while(!collision_line_check(0,16,,,true)
        && collision_line_check(0,32,,,true))
        {
            y += 1;
        }

        y -= ground_offset;

    break;
}