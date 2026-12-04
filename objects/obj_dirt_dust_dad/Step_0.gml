/// @description Insert description here
// You can write your code in this editor

//Depth
scr_depth_set(obj_kael, global.entity_depth)

image_alpha -= alpha_reduce

if (image_alpha < 0) instance_destroy()

if (image_index >= image_number - 1)
{
	image_speed = 0
	image_index = image_number - 1
}