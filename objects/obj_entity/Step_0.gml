/// @description Insert description here
// You can write your code in this editor

event_inherited()

//scr_animacao()

//Jumping
if (jump)
{
	switch(jump_state)
	{
		case "up":
			if (dtg < jump_strength - .1) dtg = lerp(dtg, jump_strength, .2)
			else jump_state = "down"
			break
		
		case "down":
			if (dtg > .1) dtg = lerp(dtg, 0, .2)
			else
			{
				jump = false
				jump_strength = 0
				jump_state = "up"
			}
			break
	}
}

//State machine
switch(state)
{
	case "moving":
		scr_create_dirt_dust(1, obj_dirt_dust, 0)
		break
		
	case "stunned":
		image_spd = 1
		velh = 0
		velv = 0
		
		if (timer_stunned > 0)
		{
			timer_stunned --
		}
		else
		{
			state = "stop"
		}
		break
}