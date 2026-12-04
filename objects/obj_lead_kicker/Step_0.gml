/// @description Insert description here
// You can write your code in this editor

event_inherited()

if (rage = true)
{
	bo_chance = start_bo_chance * 1.5
}

switch(state)
{
	case "stop":
		velh = 0
		velv = 0
		
		image_spd = 1
		scr_animation_lenght(0, 7, true)
		
		if (scr_wall_near(20))
		{
			pd = point_direction(x, y, room_width / 2, room_height / 2)
			kick_mode = "back_off"
			state = "dash"
		}
		else
		{
			scr_lead_kicker_back_off_dash()
			var chance = random(100)
			if (chance < .125 * (rage + 1) && scr_wall_near(80) = false)
			{
				timer_dash = timer_dash_max * 2
				pd = point_direction(x, y, obj_kael.x, obj_kael.y) + 180
				dash_mode = "prepare_mega_kick"
				state = "dash"
			}
			else if (chance < .85 * (rage + 1))
			{
				scr_lead_kicker_kick(1, timer_kick_end_max * 2, 56, 71, false, 7, "spin_kick")
			}
			else if (chance < 1.4 && rage = false)
			{
				scr_lead_kicker_kick(timer_kick_start_max, timer_kick_end_max,
				40, 47, true, 1, "kick")
			}
			else kick_mode = ""
		}
		
		if (distance_to_object(obj_kael) > dist_kael * 1.15 &&
		image_index > a_start + 4)
		{
			state = "moving"
		}
		break
		
	case "moving":
		pd = point_direction(x, y, obj_kael.x, obj_kael.y)
		velh = lengthdir_x(vel, pd)
		velv = lengthdir_y(vel, pd)
		
		image_spd = 1
		scr_animation_lenght(16, 23, true)
		
		if (distance_to_object(obj_kael) < dist_kael) state = "stop"
		break
		
	case "kick":
		velh = 0
		velv = 0
		
		if (image_index > a_start + timer_kick_start_frame)
		{
			if (timer_kick_start > 0)
			{
				image_spd = 0
				timer_kick_start --
			}
			else
			{
				image_spd = .75
				if (!instance_exists(obj_lead_kicker_ball))
				{
					pd = point_direction(x, y, obj_kael.x, obj_kael.y)
					var att = instance_create_depth(x + lengthdir_x(16, pd), y + lengthdir_y(16, pd),
					depth + global.item_depth, obj_lead_kicker_ball)
					att.mode = kick_mode
					att.set_vel = true
				}
			}
		}
		else image_spd = .7
		
		if (image_index >= a_end)
		{
			image_spd = 0
			image_index = a_end
			scr_lead_kicker_back_off_dash()
			
			if (timer_kick_end) > 0
			{
				timer_kick_end --
			}
			else
			{
				dash_mode = "take_ball"
				state = "dash"
			}
		}
		break
		
	case "dash":
		immune = true
		image_spd = 1
		scr_animation_lenght(32, 35, true)
		
		scr_direction(point_direction(x, y, x + velh, y + velv))
		
		switch(dash_mode)
		{
			case "take_ball":
				if (instance_exists(obj_lead_kicker_ball))
				{
					pd = point_direction(x, y, obj_lead_kicker_ball.x + obj_lead_kicker_ball.velh * 3,
					obj_lead_kicker_ball.y + obj_lead_kicker_ball.velv * 3)
				}
				if (place_meeting(x, y, obj_lead_kicker_ball) || !instance_exists(obj_lead_kicker_ball))
				{
					instance_destroy(obj_lead_kicker_ball)
					immune = false
					state = "stop"
				}
				break
			
			case "back_off":
				if (timer_dash > 0)
				{
					timer_dash --
				}
				else
				{
					immune = false
					timer_dash = timer_dash_max
					if (instance_exists(obj_lead_kicker_ball))
					{
						scr_animation_lenght(40, 47, true)
						state = "kick"
						image_index = a_end
					}
					else state = "stop"
				}
				break
				
			case "prepare_mega_kick":
				if (timer_dash > 0)
				{
					timer_dash --
				}
				else
				{
					scr_lead_kicker_kick(timer_kick_start_max * 3, timer_kick_end_max * 3.5 * (rage + 1),
					40, 47, true, 1, "mega_kick")
					immune = false
					timer_dash = timer_dash_max
				}
				break
		}
		
		velh = lengthdir_x(vel * dash_vel, pd)
		velv = lengthdir_y(vel * dash_vel, pd)
		break
}