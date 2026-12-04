/// @description Insert description here
// You can write your code in this editor

event_inherited()

velh = lengthdir_x(vel, dir)
velv = lengthdir_y(vel, dir)
image_angle = dir + 45

image_xscale += inc
image_yscale += inc

if (life > 0)
{
	life --
}
else
{
	image_alpha -= .09
	if (image_alpha <= 0)
	{
		instance_destroy()
	}
}

if (blocked = false)
{
	scr_damage(obj_kael, 500, 4, false)
}