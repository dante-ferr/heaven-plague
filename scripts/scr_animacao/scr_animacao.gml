function scr_animacao() {
	/*if (adversary = noone)
	{
		//Image
		if ((velh > 0 && velv > 0)/* || (velh > 0 && velv = 0)*) side = 0
		if ((velh < 0 && velv < 0)/* || (velh < 0 && velv = 0)*) side = 2

		if ((velh > 0 && velv < 0)/* || (velh = 0 && velv > 0)*) side = 1
		if ((velh < 0 && velv > 0)/* || (velh = 0 && velv < 0)*) side = 3
	}
	else if (state = "stop" || state = "moving")
	{
		scr_direction(point_direction(x, y, adversary.x, adversary.y))
	}*/

	switch(side)
	{
		case 0:
			image_xscale = 1
			//a_start = 0
			//a_end = image_number / 2 - 1
			facing_north = false
			break
	
		case 1:
			image_xscale = 1
			//a_start = image_number / 2
			//a_end = image_number - 1
			facing_north = true
			break
	
		case 2:
			image_xscale = -1
			//a_start = image_number / 2
			//a_end = image_number - 1
			facing_north = true
			break
	
		case 3:
			image_xscale = -1
			//a_start = 0
			//a_end = image_number / 2 - 1
			facing_north = false
			break
	}


}
