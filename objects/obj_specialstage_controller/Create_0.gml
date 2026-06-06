/// Special Stage Controller

// Espera inicial
start_delay = room_speed * 3;

// Timers
blue_timer = start_delay;
red_timer = start_delay + 60;
ring_timer = start_delay - 60;

// Intervalos de spawn
blue_min = 40;
blue_max = 80;

red_min = 60;
red_max = 120;

ring_min = 90;
ring_max = 150;

// Contador de anéis
global.special_rings = 0;