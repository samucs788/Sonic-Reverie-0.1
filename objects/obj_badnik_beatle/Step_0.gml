event_inherited();

switch(state)
{
    //----------------------------------
    // ESCONDIDO
    //----------------------------------
    case BeetleState.HIDDEN:

        visible = false;

        if (instance_exists(obj_player))
        {
            if (point_distance(x,y,obj_player.x,obj_player.y) < detect_range)
            {
                visible = true;

                audio_play_sound(sfx_breaking,1,false);

                state = BeetleState.EMERGING;
            }
        }

    break;


    //----------------------------------
    // SUBINDO
    //----------------------------------
    case BeetleState.EMERGING:

        image_index = 0;
        image_speed = 0;

        y -= move_speed;

        if (y <= start_y - 16)
        {
            y = start_y - 16;

            state = BeetleState.OPEN;
        }

    break;


    //----------------------------------
    // BOCA ABERTA
    //----------------------------------
    case BeetleState.OPEN:

        image_index = 1;
        image_speed = 0;

        if (instance_exists(obj_player))
        {
            // Sonic passando por cima do besouro
            if (
                abs(obj_player.x - x) < 20
                &&
                obj_player.y < y - 16
            )
            {
                state = BeetleState.CLOSED;
                timer = room_speed;
            }
        }

    break;


    //----------------------------------
    // BOCA FECHADA
    //----------------------------------
    case BeetleState.CLOSED:

        image_index = 2;
        image_speed = 0;

        timer--;

        if (timer <= 0)
        {
            state = BeetleState.OPEN;
        }

    break;
}