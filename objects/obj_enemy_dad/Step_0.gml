/// @description Insert description here
// You can write your code in this editor

event_inherited()

//Depth
scr_depth_set(obj_kael, global.entity_depth)

//Rage
if (hp < max_hp / 3)
{
	rage = true
}

if (state != "stop" || state != "moving")
{
	scr_direction(point_direction(x, y, adversary.x, adversary.y))
}

//scr_damage(obj_kael, 100, 5, true)