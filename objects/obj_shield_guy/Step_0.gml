/// @description Insert description here
// You can write your code in this editor

event_inherited()

//Rage
if (rage = true)
{
	vel = start_vel * 1.5
}

//State machine
switch(state)
{
	case "stop":
		//Vel
		velh = 0
		velv = 0
		
		//Animation
		image_spd = 1
		scr_animation_lenght(0, 7, true)
		
		//Changing state
		if (rage = false)
		{
			if (distance_to_object(obj_kael) > dist_kael)
			{
				state = "moving"
			}
			else state = "defense"
		}
		else
		{
			state = "moving"
		}
		break
		
	case "moving":
		//Animation
		image_spd = 1
		
		scr_animation_lenght(16, 23, true)
		
		//Vel
		var pd = point_direction(x, y, obj_kael.x, obj_kael.y)
		velh = lengthdir_x(vel, pd)
		velv = lengthdir_y(vel, pd)
		
		//Changing state
		if (distance_to_object(obj_kael) < dist_kael)
		{
			if (rage)
			{
				pd_jump = point_direction(x, y, obj_kael.x, obj_kael.y)
				state = "jump"
			}
			else state = "defense"
		}
		break
		
	case "attack":
		velh = 0
		velv = 0
		image_spd = 7
		
		scr_animation_lenght(48, 55, true)
		
		if (timer_attack_start > 0)
		{
			image_index = a_start
			image_spd = 0
			timer_attack_start --
		}
		
		if (image_index > a_end)
		{
			if (timer_attack_end = timer_attack_end_max)
			{
				var att = instance_create_depth(x, y, depth + facing_north * global.item_depth, obj_shield_guy_attack)
				att.velh = lengthdir_x(att.vel, side * 90 - 45)
				att.velv = lengthdir_y(att.vel, side * 90 - 45)
				
				scr_push(5, side * 90 - 225)
			}
			
			if (timer_attack_end > 0)
			{
				image_index = a_end
				image_spd = 0
				timer_attack_end --
			}
		}
		
		if (timer_attack_end <= 0)
		{
			image_spd = -1
			if (image_index <= a_start)
			{
				if (rage = false) state = "stop"
				else state = "casting_shield"
				timer_attack_end = timer_attack_end_max
				timer_attack_start = timer_attack_start_max
			}
		}
		
		break
		
	case "defense":
		image_spd = 2
		velh = 0
		velv = 0
		defense = true
		scr_animation_lenght(32, 39, true)
		
		if (image_index > a_end - .5)
		{
			image_spd = 0
			image_index = a_end
		}
		/*
		if (obj_kael_shield.hp <= 0)
		{
			state = "stunned"
		}*/
		
		var chance = random(100)
		
		if (chance < .7) state = "attack"
		else if (chance < 1.5)
		{
			state = "jump"
			pd_jump = point_direction(x, y, obj_kael.x, obj_kael.y)
		}
		
		if (distance_to_object(obj_kael) > dist_kael)
		{
			state = "moving"
		}
		break
		
	case "stunned":
		image_spd = 1
		velh = 0
		velv = 0
		
		scr_animation_lenght(64, 71, true)
		if (timer_stunned > 0) timer_stunned --
		else
		{
			state = "stop"
			timer_stunned = timer_stunned_max
		}
		break
		
	case "jump":
		image_spd = .5
		immune = true
		
		velh = lengthdir_x(vel * 1.2, pd_jump)
		velv = lengthdir_y(vel * 1.2, pd_jump)
		
		scr_animation_lenght(80, 87, true)
		
		if (image_index >= a_end)
		{
			image_spd = 0
			image_index = a_end
		}
		
		if (timer_jump > timer_jump_max / 2) dtg = lerp(dtg, 23, .2)
		else dtg = lerp(dtg, 0, .1)
		
		if (timer_jump > 0)
		{
			timer_jump --
		}
		else
		{
			timer_jump = timer_jump_max
			dtg = 0
			immune = false
			state = "attack"
		}
		break
		
	case "casting_shield":
		image_spd = 7
		velh = 0
		velv = 0
		
		scr_animation_lenght(96, 103, true)
		
		if (timer_attack_start > 0)
		{
			image_index = a_start
			image_spd = 0
			timer_attack_start --
		}
		
		if (image_index > a_end - 1 && shield_is_back = false)
		{
			if (!instance_exists(obj_shield_guy_shield))
			{
				var att = instance_create_depth(x, y, depth + facing_north * global.item_depth, obj_shield_guy_shield)
				att.vel_h = lengthdir_x(att.vel, point_direction(x, y, obj_kael.x, obj_kael.y))
				att.vel_v = lengthdir_y(att.vel, point_direction(x, y, obj_kael.x, obj_kael.y))
				att.image_xscale = image_xscale * (facing_north * -2 + 1)
			}
			
			image_spd = 0
			switch(obj_shield_guy_shield.state)
			{
				case "go":
					image_index = a_end - 1
					sh_hand_x = x - 3 * image_xscale
					sh_hand_y = y + 3
					break
		
				case "back":
					image_index = a_end
					sh_hand_x = x - 11 * image_xscale
					sh_hand_y = y + 6
					break
			}
			
		}
		
		if (place_meeting(x, y, obj_shield_guy_shield) &&
		obj_shield_guy_shield.state = "back")
		{
			instance_destroy(obj_shield_guy_shield)
			image_index = a_end - 3
			shield_is_back = true
		}
		
		if (shield_is_back = true)
		{
			image_spd = -.6
			if (image_index <= a_start && image_spd < 0)
			{
				state = "stop"
				shield_is_back = false
				timer_attack_end = timer_attack_end_max
				timer_attack_start = timer_attack_start_max
			}
		}
		break
}