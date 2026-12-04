/// @description Insert description here
// You can write your code in this editor

if (y < my_floor)
{
	y += sign(my_floor) * grav
	x += side
	image_angle += rot_side
}
else
{
	layer = layer_get_id("floor_entities")
}

if (life > 0)
{
	life --
}
else
{
	if (image_alpha > 0)
	{
		image_alpha -= dis
	}
	else
	{
		instance_destroy()
	}
}