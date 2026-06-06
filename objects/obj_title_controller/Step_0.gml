switch(state)
{
    //----------------------------------
    // TELA PRETA
    //----------------------------------
    case TitleState.BLACK:

        timer++;

        if(timer >= 30)
        {
            timer = 0;
            state = TitleState.RING;
        }

    break;


    //----------------------------------
    // ANEL DESCENDO
    //----------------------------------
    case TitleState.RING:

        ring_y += ring_speed;

        if(ring_y >= ring_target_y)
        {
            ring_y = ring_target_y;

            flash_alpha = 0;
            flash_dir = 1;

            state = TitleState.FLASH;
        }

    break;


    //----------------------------------
    // FLASH BRANCO
    //----------------------------------
    case TitleState.FLASH:

        flash_alpha += 0.15 * flash_dir;

        // Fade IN
        if(flash_dir == 1 && flash_alpha >= 1)
        {
            flash_alpha = 1;
            flash_dir = -1;
        }

        // Fade OUT
        if(flash_dir == -1 && flash_alpha <= 0)
        {
            flash_alpha = 0;
            state = TitleState.TITLE;
        }

    break;


    //----------------------------------
    // TELA DE TITULO
    //----------------------------------
    case TitleState.TITLE:

        //----------------------------------
        // Flutuação
        //----------------------------------

        float_timer += 0.03;

        //----------------------------------
        // Press Any Button piscando
        //----------------------------------

        button_timer++;

        if(button_timer >= 30)
        {
            button_timer = 0;
            button_visible = !button_visible;
        }

        //----------------------------------
        // Tecla pressionada
        //----------------------------------

        if(!transitioning)
        {
            if(
                keyboard_check_pressed(vk_enter) ||
                keyboard_check_pressed(vk_space) ||
                keyboard_check_pressed(ord("Z")) ||
                keyboard_check_pressed(ord("X"))
            )
            {
                transitioning = true;
            }
        }

        //----------------------------------
        // Fade preto
        //----------------------------------

        if(transitioning)
        {
            black_fade += 0.04;

            if(black_fade >= 1)
            {
                room_goto(rm_stage_select);
            }
        }

    break;
}