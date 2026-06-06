//============================
// Efeito ondulado (desativado)
//============================

//surface_deform(
//    global.window_width,
//    global.window_height,
//    deform_data,
//    global.object_timer,
//    1
//);


//============================
// Background
//============================

draw_sprite_stretched(
    spr_levsel_bg,
    0,
    0,
    0,
    global.window_width,
    global.window_height
);

// Reset shader
shader_reset();


//============================
// Fonte
//============================

draw_set_font(global.text_random);


//============================
// Texto animado
//============================

var DevText = string_upper(quotes[quote_index]);

for(var i = 0; i < string_length(DevText); i++)
{
    var size = string_width(string_copy(DevText, 0, i));

    draw_text(
        floor(((global.window_width/2) - string_width(DevText)/2) + size),
        floor((global.window_height/2) - 96 + (8 * dsin((current_time/3) + (24*i)))),
        string_char_at(DevText, i + 1)
    );
}


//============================
// Alinhamento
//============================

draw_set_halign(fa_left);


//============================
// Lista de zonas
//============================

var zone_arr = array_length(zone_list);

for(var i = 0; i < zone_arr; ++i)
{
    if(i == zone_sel)
    {
        palette_swap(tex_pal_textselect1, 1);
    }

    draw_text(
        (global.window_width / 2) - 128,
        ((global.window_height / 2) - 64) + (14 * i),
        zone_list[i][0]
    );

    // ACT:
    draw_text(
        (global.window_width / 2) + 48,
        ((global.window_height / 2) - 64) + (14 * i),
        "ACT:"
    );

    // Atos
    for(var j = 0; j < array_length(zone_list[i]) - 1; ++j)
    {
        if(i == zone_sel && j == act_sel)
        {
            palette_swap(tex_pal_textselect1, 1);
        }
        else
        {
            shader_reset();
        }

        draw_text(
            (global.window_width / 2) + 80 + (12 * j),
            ((global.window_height / 2) - 64) + (14 * i),
            string(j + 1)
        );

        shader_reset();
    }
}


//============================
// Sound Test
//============================

if(zone_sel == zone_arr)
{
    palette_swap(tex_pal_textselect1,1);
}

draw_text(
    (global.window_width / 2) - 128,
    (global.window_height / 2) + 88,
    "SOUND TEST:"
);

draw_text(
    (global.window_width / 2) + 80,
    (global.window_height / 2) + 88,
    (sound_sel > 9 ? "" : "0") + string(sound_sel)
);

shader_reset();