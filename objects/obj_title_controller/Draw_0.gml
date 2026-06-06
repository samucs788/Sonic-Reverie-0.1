draw_clear(c_black);

switch(state)
{
    //----------------------------------
    // TELA PRETA
    //----------------------------------
    case TitleState.BLACK:
    break;


    //----------------------------------
    // ANEL DESCENDO
    //----------------------------------
    case TitleState.RING:

        draw_sprite_ext(
            spr_title_ring,
            0,
            ring_x,
            ring_y,
            0.30,
            0.30,
            0,
            c_white,
            1
        );

    break;


    //----------------------------------
    // FLASH BRANCO
    //----------------------------------
    case TitleState.FLASH:

        draw_sprite_ext(
            spr_title_ring,
            0,
            ring_x,
            ring_target_y,
            0.30,
            0.30,
            0,
            c_white,
            1
        );

        draw_set_alpha(flash_alpha);

        draw_set_color(c_white);

        draw_rectangle(
            0,
            0,
            room_width,
            room_height,
            false
        );

        draw_set_alpha(1);

        draw_set_color(c_white);

    break;


    //----------------------------------
    // TELA DE TÍTULO
    //----------------------------------
    case TitleState.TITLE:

        //----------------------------------
        // FUNDO
        //----------------------------------

        draw_sprite_stretched(
            spr_title_bg,
            0,
            0,
            0,
            room_width,
            room_height
        );

        //----------------------------------
        // FLUTUAÇÃO
        //----------------------------------

        var yy = sin(float_timer) * 4;

        //----------------------------------
        // SONIC
        //----------------------------------

        draw_sprite_ext(
            spr_title_sonic,
            0,
            room_width * 0.5,
            100 + yy,
            0.60,
            0.60,
            0,
            c_white,
            1
        );

        //----------------------------------
        // LOGO
        //----------------------------------

        draw_sprite_ext(
            spr_title_logo,
            0,
            room_width * 0.5,
            170 + yy,
            0.30,
            0.30,
            0,
            c_white,
            1
        );

        //----------------------------------
        // PRESS ANY BUTTON
        //----------------------------------

        if(button_visible)
        {
            draw_sprite(
                spr_press_any_button,
                0,
                room_width * 0.5,
                220
            );
        }

        //----------------------------------
        // FADE PRETO AO APERTAR
        //----------------------------------

        if(transitioning)
        {
            draw_set_alpha(black_fade);

            draw_set_color(c_black);

            draw_rectangle(
                0,
                0,
                room_width,
                room_height,
                false
            );

            draw_set_alpha(1);

            draw_set_color(c_white);
        }

    break;
}