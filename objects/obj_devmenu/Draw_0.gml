/// @description Draw dev menu

//Hope this works
gpu_set_blendenable(false);

var c, cx, cy, sw, sh;

c = view_camera[view_current];
cx = camera_get_view_x(c);
cy = camera_get_view_y(c);

sw = global.window_width;
sh = global.window_height;

draw_sprite(BackgroundImage, 0, cx, cy);

//It does!
gpu_set_blendenable(true);


//Draw background
draw_set_color(c_black);
draw_set_alpha(0.75);

draw_rectangle(
    cx,
    cy,
    cx+sw,
    cy+sh,
    false
);

draw_set_color(c_white);
draw_set_alpha(1);


if(!surface_exists(Surface))
{
    Surface = surface_create(sw,sh);
}

surface_set_target(Surface);


//============================
// Fonte
//============================

draw_set_font(global.font_small);
draw_set_halign(fa_center);

draw_clear_alpha(c_black,0);


//============================
// CÍRCULOS DECORATIVOS
//============================

if(!variable_global_exists("circle_angle"))
{
    global.circle_angle = 0;
}

global.circle_angle += 2;


// Círculo esquerda
draw_sprite_ext(
    spr_circulo_bg_2,
    0,
    60,
    70,
    1,
    1,
    global.circle_angle,
    c_white,
    0.3
);


// Círculo direita
draw_sprite_ext(
    spr_circulo_bg_2,
    0,
    sw-80,
    sh/2,
    1.5,
    1.5,
    -global.circle_angle,
    c_white,
    0.3
);


// Círculo inferior
draw_sprite_ext(
    spr_circulo_bg_1,
    0,
    sw/2,
    sh-40,
    2,
    2,
    global.circle_angle*0.5,
    c_white,
    0.2
);


//============================
// MENU
//============================

switch(Section)
{
    case 0:

        draw_set_alpha(0.7);

        draw_rectangle(
            0,
            (sh/2)-16+(8*Select),
            sw,
            (sh/2)-16+8+(8*Select),
            false
        );

        draw_set_alpha(1);

        var DevText = string_upper("**Welcome to dev hell!**");

        for(var i = 0; i < string_length(DevText); i++)
        {
            draw_text(
                (sw/2)+(8*i)-8*string_length(DevText)/2,
                (sh/2)-64+(8*dsin((current_time/4)+8*i)),
                string_char_at(DevText,i+1)
            );
        }

        draw_text(sw/2,(sh/2)-16,string_upper("Presentation"));
        draw_text(sw/2,(sh/2)-8,string_upper("Level Select"));
        draw_text(sw/2,(sh/2),string_upper("Every Room"));
        draw_text(sw/2,(sh/2)+8,string_upper("Exit"));

    break;


    case 1:

        draw_set_alpha(0.7);

        draw_rectangle(
            0,
            (sh/2),
            sw,
            (sh/2)+8,
            false
        );

        draw_set_alpha(1);

        draw_text(
            sw/2,
            (sh/2)-64-(8*Select),
            string_upper("**Select the presentation**")
        );

        for(var i=0;i<array_length(Presentation);i++)
        {
            draw_text(
                sw/2,
                (sh/2+(8*i))-(8*Select),
                string_upper(string(room_get_name(Presentation[i])))
            );
        }

    break;


    case 3:

        draw_set_alpha(0.7);

        draw_rectangle(
            0,
            (sh/2),
            sw,
            (sh/2)+8,
            false
        );

        draw_set_alpha(1);

        draw_text(
            sw/2,
            (sh/2)-64-(8*Select),
            string_upper("**EVERY GAME ROOM**")
        );

        for(var i=0;i<=room_last;i++)
        {
            draw_text(
                sw/2,
                (sh/2+(8*i))-(8*Select),
                string_upper(string(room_get_name(i)))
            );
        }

    break;
}


draw_set_halign(fa_left);

draw_text(
    4,
    sh-12,
    string_upper(string(window_get_caption()+" "+GM_version))
);

if(Section>0)
{
    draw_text(
        4,
        sh-20,
        "PRESS S TO GO BACK."
    );
}

surface_reset_target();

draw_surface(
    Surface,
    cx,
    cy
);