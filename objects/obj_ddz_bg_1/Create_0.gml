/// @description Add background
	
	//Inherit the parent event
	event_inherited();
	
	//Vertical scroll factor
	var v_scroll = 0.88;
	
	//Background mode (Used for BG switch)
	bg_mode = 0;
	
	//Add backgrounds, ID starting out from 0, increments by 1 with each background added
	add_background(spr_bg_eh, 0, 0.9, v_scroll, 0, 0, 0, 23);
	add_background(spr_bg_ddz_clouds_6, 0, 0.97, v_scroll, -0.20, 0, 0, 65);
	add_background(spr_bg_ddz_clouds_1, 0, 0.99, v_scroll, 0, 0, 0, 18);
	add_background(spr_bg_coluns_2, 0, 0.98, v_scroll, 0, 0, 0, 22);
	add_background(spr_bg_eh_3, 0, 0.97, v_scroll, 0, 0, 0, 19);
	add_background(spr_bg_coluns_1, 0, 0.96, v_scroll, 0, 0, 0, 26);
	add_background(spr_bg_ddz_clouds_5, 0, 0.97, v_scroll, -0.05, 0, 0, 26);
	add_background(spr_bg_ddz_clouds_3, 0, 0.95, v_scroll, 0, 0, 0, 28);
	add_background(spr_bg_eh_5, 0, 0.95, v_scroll, 0, 0, 0, 25);
	//add_background(spr_bg_eh_5, 0, 0.97, v_scroll, 0, 0, 0, 267);
	//add_background_line(spr_bg_eh_4, 0, 0.94, v_scroll, 0, 0, 0, 254, 2, 0.003);
	//add_background(spr_bg_aaz_mountains, 0, 0.98, v_scroll, 0, 0, 0, 80);
	//add_background(spr_bg_aaz_mountains, 1, 0.94, v_scroll, 0, 0, 0, 80);
	//add_background(spr_bg_aaz_bottom, 4, 1, v_scroll, 0, 0, 0, 164);
	//add_background(spr_bg_aaz_bottom, 2, 0.84, v_scroll, 0, 0, 0, 144);
	//add_background(spr_bg_aaz_bottom, 0, 0.8, v_scroll, 0, 0, 0, 144);
	//add_background(spr_bg_aaz_bottom, 1, 0.78, v_scroll, 0, 0, 0, 144);
	//add_background(spr_bg_aaz_bottom, 3, 0.72, v_scroll, 0, 0, 0, 144);
	//add_background(spr_bg_aaz_bottom, 5, 1, 1, 0, 0, 0, 0, false);
	// You may use fractions as parallax factors too!
	//add_background(spr_bg_aaz_ruins, 0, 2/3, 2/3, 0, 0, 0, 354, false);
	//add_background(spr_bg_aaz_ruins, 1, 2/3, 2/3, 0, 0, 0, 930, false);
	// HCZ-like 3d water parallax
	//add_background_line(spr_bg_aaz_water, 1, 2/3, 2/3, 0, 0, 0, 930, 1, (2/3)/96);
	/* In the above example, 2/3 is the X factor of the top part of the water, and 96 is the height.
	This allows for the top of the water parallax to be the same speed as the horizon and the bottom
	of the water parallax to be the same speed as the foreground. In previous versions of Harmony
	Framework the calculation for the speeds was done in a way that required extra math to be done
	for this effect, but now it can be done with a single divison!*/
