// Script assets have changed for v2.3.0 see
// https://help.yoyogames.com/hc/en-us/articles/360005277377 for more information

function scr_dash(dash_vel, dir){
	//Image
	image_angle = point_direction(x, y, x + velh, y + velv)
	
	//Speed and ending dash
	if (timer_dash_start > 0)
	{
		timer_dash_start --
		velh = lengthdir_x(dash_vel, dir)
		velv = lengthdir_y(dash_vel, dir)
	}
	else
	{
		var amount = .1
		velh = lerp(velh, 0, amount)
		velv = lerp(velv, 0, amount)
			
		if (timer_dash_end > 0) timer_dash_end --
		else
		{
			timer_dash_start = timer_dash_start_max
			timer_dash_end = timer_dash_end_max
			return "finished"
		}
	}
}