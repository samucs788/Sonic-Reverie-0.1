/// @description Creation

BackgroundImage = sprite_create_from_surface(
    application_surface,
    0,
    0,
    global.window_width,
    global.window_height,
    false,
    0,
    0,
    0
);

Surface = noone;

Section = 0;
Select = 0;
CoolDown = 4;


// Storage array
Presentation = [];
//Stages = [rm_arboreal_agate1, rm_arboreal_agate2, rm_bridge];
Unfinished = [];


//============================
// Círculos decorativos
//============================

// Círculo superior esquerdo
instance_create_depth(
    80,
    80,
    100,
    obj_deco
);

// Círculo centro
instance_create_depth(
    global.window_width/2,
    global.window_height/2,
    100,
    obj_deco
);

// Círculo inferior direito
instance_create_depth(
    global.window_width-100,
    global.window_height-80,
    100,
    obj_deco
);

// Círculos decorativos
circle_angle = 0;