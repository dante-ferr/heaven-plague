///@arg obj
function scr_colisao(argument0) {

	var am = 2.25
	repeat(abs(velh) * am)
	{
		if (!place_meeting(x + sign(velh), y, argument0) &&
		!place_meeting(my_x + sign(velh), my_y, argument0))
		{
			x += sign(velh) / am
		}
		else
		{
			velh = 0
		}
	}
	repeat(abs(velv) * am)
	{
		if (!place_meeting(x, y + sign(velv), argument0) &&
		!place_meeting(my_x, my_y + sign(velv), argument0))
		{
			y += sign(velv) / am
		}
		else
		{
			velv = 0
		}
	}


}
