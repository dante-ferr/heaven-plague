function scr_lead_kicker_back_off_dash() {
	if (distance_to_object(obj_kael) < 30)
	{
		var chance = random(100)
		if (chance < bo_chance)
		{
			pd = point_direction(obj_kael.x, obj_kael.y, x, y)
			dash_mode = "back_off"
			state = "dash"
		}
	}


}
