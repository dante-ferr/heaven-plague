/// @description Insert description here
// You can write your code in this editor

event_inherited()

//Flash shader
if (flashAlpha > 0)
{
	shader_set(shd_flash)
	
	draw_sprite_ext(sprite_index, image_index, x, y, image_xscale, image_yscale,
	image_angle, flashColor, flashAlpha)
	
	if (flashAlpha > 0) flashAlpha -= .05
	shader_reset()
}

//Rage
/*
if (r_frame < 6) r_frame += .2
else r_frame = 0

if (rage && draw_rage_symbol && state != "rage_animation")
{
	draw_sprite_ext(spr_rage, r_frame, x + sprite_width / 5,
	y - sprite_height / 5, 1, 1, 0, c_white, 1)
}*/