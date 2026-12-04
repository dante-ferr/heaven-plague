/// @description Insert description here
// You can write your code in this editor

//Animation
if (image_index > a_end || image_index < a_start) image_index = a_start

//var fd = 3 * frame_duration[floor(image_index)] / 50 / 4.55
var fd = 1 / (3 * (frame_duration[floor(image_index)] + image_spd) / 500)
image_speed = fd

//Push
if (timer_push > 0) 
{
	velh = lengthdir_x(push_power, push_dir)
	velv = lengthdir_y(push_power, push_dir)
	timer_push --
}

//Collision
scr_colisao(obj_collider)

/*
//Surface
surface_set_target(surf)
draw_sprite_ext(sprite_index, image_index, 0, 0,
image_xscale, image_yscale, image_angle, c_white, image_alpha)
surface_reset_target()