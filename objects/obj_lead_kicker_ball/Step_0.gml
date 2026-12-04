/// @description Insert description here
// You can write your code in this editor

switch(mode)
{
	case "kick":
		if (blocked = false) scr_damage(obj_kael, 250, 3, false)
		else
		{
			scr_damage(obj_enemy_dad, 250, 3, false)
		}
		scr_animation_lenght(0, 0, false)
		
		vel = 7.5
		
		break
		
	case "mega_kick":
		scr_damage(obj_kael, 400, 4, true)
		scr_animation_lenght(1, 1, false)
		
		vel = 12 * ((obj_lead_kicker.rage * .7) + 1)
		break
		
	case "spin_kick":
		scr_damage(obj_kael, 300, 5, false)
		scr_animation_lenght(2, 7, false)
		
		vel = 2
		pd = lerp(pd, point_direction(x, y, obj_kael.x, obj_kael.y), .5)
		break
}

if (set_vel = true)
{
	velh = lengthdir_x(vel, pd)
	velv = lengthdir_y(vel, pd)
	if (mode != "spin_kick") set_vel = false
}

if (place_meeting(x + velh, y, obj_collider))
{
	velh *= -1
}
if (place_meeting(x, y + velv, obj_collider))
{
	velv *= -1
}