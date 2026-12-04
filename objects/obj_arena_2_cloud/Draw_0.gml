/// @description Insert description here
// You can write your code in this editor

if (rwm_frame < 3)
{
	rwm_frame += 0.05
}
else
{
	rwm_frame = 0
}

var i_start = x - 16
var i_max = x + sprite_width + 16
var j_start = y - 16
var j_end = y + sprite_height + 16
for (var i = i_start; i < i_max / 16; i ++)
{
	for (var j = j_start; j < j_end / 16; j ++)
	{
		xx = floor(i) * 16
		yy = floor(j) * 16
		if (position_meeting(xx + 16, yy, self)/* ||
		position_meeting(xx - 1, yy, self) ||
		position_meeting(xx, yy + 16, self) ||
		position_meeting(xx, yy - 1, self)*/)
		{
			draw_sprite(spr_reflection_water_movement, rwm_frame, xx, yy)
		}
	}
}