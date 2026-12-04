/// @description Insert description here
// You can write your code in this editor

//Alpha
image_alpha -= .05

if (image_alpha <= 0)
{
	instance_destroy()
}

//Speed
var len = vel
var dir = image_angle
velh = lengthdir_x(len, dir)
velv = lengthdir_y(len, dir)

//Scale
var add = .1
image_xscale += add
image_yscale += add

//Damage
if (image_alpha > .2)
{
	if (blocked = false)
	{
		scr_damage(obj_kael, 390, 3.5, false)
		with (target) scr_stun(90)
	}
}