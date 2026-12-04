function scr_state_change_chance(actions, chances) {
	randomize() var chance = random(100)
	
	var w = array_length(actions)
	var ch = 0

	for (var i = 0; i < w; i ++)
	{
		ch += chances[i]
		if (chance < ch)
		{
			image_index = 0
			state = actions[i]
			break
		}
	}
	return state
}

/*
function scr_state_change_chance(argument0) {
	randomize() var chance = random(100)

	var w = ds_grid_width(argument0)
	var ch = 0

	for (var i = 0; i < w; i ++)
	{
		ch += argument0[# i, 1]
		if (chance < ch)
		{
			image_index = 0
			state = argument0[# i, 0]
			return argument0[# i, 0]
			break
		}
	}
}
*/