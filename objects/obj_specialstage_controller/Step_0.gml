/// Special Stage Controller

//----------------------------------
// Espera inicial
//----------------------------------

if (start_delay > 0)
{
    start_delay--;
    exit;
}

//----------------------------------
// Timers
//----------------------------------

blue_timer--;
red_timer--;
ring_timer--;

//----------------------------------
// BOLAS AZUIS
//----------------------------------

if (blue_timer <= 0)
{
    var orb = instance_create_depth(
        irandom(room_width),
        0,
        0,
        obj_blue_orb
    );

    if (irandom(1))
    {
        orb.y = -32;
        orb.move_dir = 1;
    }
    else
    {
        orb.y = room_height + 32;
        orb.move_dir = -1;
    }

    blue_timer = irandom_range(
        blue_min,
        blue_max
    );
}

//----------------------------------
// BOLAS VERMELHAS
//----------------------------------

if (red_timer <= 0)
{
    var side = irandom(1);

    if (side == 0)
    {
        var orb = instance_create_depth(
            -32,
            irandom(room_height),
            0,
            obj_red_orb
        );

        orb.move_dir = 1;
    }
    else
    {
        var orb = instance_create_depth(
            room_width + 32,
            irandom(room_height),
            0,
            obj_red_orb
        );

        orb.move_dir = -1;
    }

    red_timer = irandom_range(
        red_min,
        red_max
    );
}

//----------------------------------
// ANÉIS
//----------------------------------

if (ring_timer <= 0)
{
    var ring = instance_create_depth(
        irandom(room_width),
        0,
        0,
        obj_special_ring
    );

    if (irandom(1))
    {
        ring.y = -32;
        ring.move_dir = 1;
    }
    else
    {
        ring.y = room_height + 32;
        ring.move_dir = -1;
    }

    ring_timer = irandom_range(
        ring_min,
        ring_max
    );
}