/// @description Insert description here
// You can write your code in this editor

event_inherited()

//Mega ball
switch(state)
{
	case "attack_ball":
		var delay_frame = a_start + 3
		if (image_index >= delay_frame && ab_mega = true)
		{
			if (timer_attack_ball_start > 0)
			{
				var mab = spr_googy_mega_attack_ball
				var mab_frame_add = .35
			
				if (mega_attack_ball_frame < sprite_get_number(mab)) mega_attack_ball_frame += mab_frame_add
				
				if (facing_north) var xscale = image_xscale * -1
				else var xscale = image_xscale
				draw_sprite_ext(mab, mega_attack_ball_frame, x, y, xscale, 1, 0, c_white, 1)
			}
			else
			{
				mega_attack_ball_frame = 0
			}
		}
		break
}