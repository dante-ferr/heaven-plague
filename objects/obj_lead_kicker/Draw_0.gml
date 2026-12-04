/// @description Insert description here
// You can write your code in this editor

event_inherited()

switch(state)
{
	case "dash":
		scr_speed_ghost(3, a_start)
		break
		
	case "kick":
		switch(kick_mode)
		{
			case "mega_kick":
				if (timer_kick_start > 0)
				{
					if (mk_impact_frame < 3)
					{
						mk_impact_frame += mk_impact_spd
					}
					draw_sprite_ext(spr_lead_kicker_mega_kick_impact, mk_impact_frame,
					x, y, image_xscale, image_yscale, 0, c_white, .75)
				}
				else mk_impact_frame = 0
				break
		}
		break
}