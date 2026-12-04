/// @description Insert description here
// You can write your code in this editor

event_inherited()

//Damage
if (blocked = false)
{
	scr_damage(obj_kael, 250, 4, false)
}

if (image_index >= image_number - 1)
{
	instance_destroy()
}