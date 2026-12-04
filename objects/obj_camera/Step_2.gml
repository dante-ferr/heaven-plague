/// @description Insert description here
// You can write your code in this editor

if (obj_kael.adversary != noone && instance_exists(obj_kael.adversary))
{
	var mx = 90
	var x1 = obj_kael.x
	var y1 = obj_kael.y
	var x2 = obj_kael.adversary_x
	var y2 = obj_kael.adversary_y
	
	var len = clamp(point_distance(x1, y1, x2, y2), 0, mx)
	dir = point_direction(x1, y1, x2, y2)
	
	target_x = x1 + lengthdir_x(len, dir)
	target_y = y1 + lengthdir_y(len, dir)
}
else
{
	target_x = obj_kael.x
	target_y = obj_kael.y
}

if (shake_time > 0)
{
	shake_time --
	randomize()
	shake_x = choose(-shake_power, shake_power)
	shake_y = choose(-shake_power, shake_power)
}
else
{
	shake_x = 0
	shake_y = 0
	shake_power = 0
}

x = lerp(x, target_x, .15) + shake_x
y = lerp(y, target_y, .15) + shake_y