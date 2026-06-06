/// @description Step

// Desativa objetos desnecessários
instance_deactivate_all(true);
instance_activate_object(Input);
instance_activate_object(obj_window);
instance_activate_object(obj_deco);

// Sair do menu
if (keyboard_check_pressed(vk_escape) && CoolDown == 0)
{
    instance_activate_all();
    instance_destroy();
}


// Navegação
if (keyboard_check_pressed(vk_up))
{
    Select--;
}

if (keyboard_check_pressed(vk_down))
{
    Select++;
}


// Limites do menu principal
if (Section == 0 && Select < 0)
{
    Select = 3;
}

if (Section == 0 && Select > 3)
{
    Select = 0;
}


// Cooldown
CoolDown = max(CoolDown - 1, 0);


// Limites das seções
switch(Section)
{
    case 1:
        Select = clamp(
            Select,
            0,
            array_length(Presentation)-1
        );
    break;

    case 3:
        Select = clamp(
            Select,
            0,
            room_last
        );
    break;
}


// Entrar em seção
if (keyboard_check_pressed(vk_enter) && Section == 0)
{
    Section = Select + 1;
    CoolDown = 2;
    Select = 0;
}


// Confirmar seleção
if (keyboard_check_pressed(vk_enter) && CoolDown == 0)
{
    instance_activate_all();

    switch(Section)
    {
        case 1:
            room_goto(Presentation[Select]);
            reset_stage_data();
        break;

        case 3:
            room_goto(Select);
            reset_stage_data();
        break;
    }
}


// Voltar
if (keyboard_check_pressed(ord("S")) && Section > 0)
{
    Section = 0;
    Select = 0;
}


// Sair do jogo
if (Section == 4)
{
    game_end();
}

circle_angle += 2;