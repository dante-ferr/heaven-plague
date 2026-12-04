///@arg intensity
///@arg obj
///@arg dust
function scr_create_dirt_dust(argument0, argument1, argument2) {

	if (timer_create_dust[argument2] > 0) timer_create_dust[argument2] -= argument0
	else
	{
		var dd = instance_create_depth(x, y, depth, argument1)
		dd.dad = self
		timer_create_dust[argument2] = max_timer_create_dust
	}


}
