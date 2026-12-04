/// @description Insert description here
// You can write your code in this editor

//Drawing shadow
/*
if (draw_shadow = true)
{
	draw_sprite(shadow, 0, x, y)
}*/

//Drawing me
draw_sprite_ext(sprite_index, image_index, x, y - dtg,
image_xscale, image_yscale, image_angle, image_blend, image_alpha)