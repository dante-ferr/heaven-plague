/// @description Insert description here
// You can write your code in this editor

event_inherited()

if (set_ia = true)
{
	var x1 = dad.x
	var y1 = dad.y
	var x2 = dad.x + dad.velh
	var y2 = dad.y + dad.velv
	image_angle = point_direction(x1, y1, x2, y2) + 45
	set_ia = false
}