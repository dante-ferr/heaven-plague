/// @description Insert description here
// You can write your code in this editor

event_inherited()

if (flashAlpha > 0)
{
	shader_set(shd_flash)
	
	draw_sprite_ext(sprite_index, image_index, x, y, image_xscale, image_yscale,
	image_angle, flashColor, flashAlpha)
	
	if (flashAlpha > 0) flashAlpha -= .05
	
	shader_reset()
}

//State machine
switch(state)
{
	case "dash":
		//Drawing speed ghost
		if (timer_dash_start > 0)
		{
			scr_speed_ghost(4, a_start)
		}
		break
}