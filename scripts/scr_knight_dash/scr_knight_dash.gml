///@arg dir
function scr_knight_dash(argument0) {

	//Immunity
	immune = true

	//Speed
	if (timer_dash = timer_dash_max)
	{
		var dd = instance_create_depth(x, y, depth, obj_dirt_dust_1)
		dd.dad = self
		dir = argument0
	}

	velh = lengthdir_x(dash_vel, dir)
	velv = lengthdir_y(dash_vel, dir)

	//Image
	image_spd = 0

	//Timer
	if (timer_dash > 0) timer_dash --
	else
	{
		if (distance_to_kael < dist_kael)
		{
			scr_direction(kael_pd)
			scr_state_change_chance(wdenka)
		}
		else
		{
			state = "stop"
			dash_dir = noone
		}
		immune = false
		timer_dash = timer_dash_max
	}


}
