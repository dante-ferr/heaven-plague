/// @description Insert description here
// You can write your code in this editor

//Adversary target
if (adversary != noone && instance_exists(adversary))
{
	target_rot += target_rs
	var alpha = .1
	var t_color = make_color_rgb(180, 102, 97)
	var ts_color = c_black//make_color_rgb(125, 71, 95)
	
	var color = [t_color, ts_color]
	var xx = adversary_x
	var yy = [adversary_y, adversary_y + 2]
	
	for (var i = 0; i < 1; i ++)
	{
		draw_sprite_ext(spr_target, 0, xx, yy[i], 1, 1, target_rot, color[i], alpha)
	}
}
else
{
	target_x = x
	target_y = y
}