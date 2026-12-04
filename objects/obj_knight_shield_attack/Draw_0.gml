/// @description Insert description here
// You can write your code in this editor

draw_self()

for (var i = 0; i < 6; i ++)
{
	var yy = y - i * 2
	draw_sprite_ext(sprite_index, 0, x, yy, image_xscale, image_yscale, image_angle, c_white, image_alpha)
}