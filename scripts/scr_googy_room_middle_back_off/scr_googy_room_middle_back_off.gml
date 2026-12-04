function scr_googy_room_middle_back_off() {
	if (scr_wall_near(5))
	{
		pd = point_direction(x, y, room_width / 2, room_height / 2)
		state = "teleport"
	}


}
