/// @description Insert description here
// You can write your code in this editor

event_inherited()

velh = lengthdir_x(vel, pd)
velv = lengthdir_y(vel, pd)

switch(state)
{
	case "normal":
		scr_animation_lenght(0, 7, false)
		if (blocked = false)
		{
			scr_damage(obj_kael, 300, 3, false)
		}
		if (blocked = true || place_meeting(x, y, obj_collider))
		{
			state = "destroyed"
		}
		break
		
	case "destroyed":
		velh = 0
		velv = 0
		scr_animation_lenght(8, 11, false)
		if (image_index >= a_end) instance_destroy()
		break
}