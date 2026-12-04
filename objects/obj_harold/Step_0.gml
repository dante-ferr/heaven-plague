/// @description Insert description here
// You can write your code in this editor

event_inherited()

if (rage = true && (state = "moving" || state = "stop"))
{
	if (rage_animation = false)
	{
		rage_animation = true
		state = "rage_animation"
	}
	vel = start_vel * 1.25
	timer_spin_attack_max = timer_spin_attack_max_start * 2.2
}
else
{
	if (distance_to_object(obj_kael) < dist_kael * 1.75 &&
	state != "back_off")
	{
		if (timer_stop > 0) timer_stop --
		else if (state = "stop")
		{
			state = "back_off"
		}
	}
	else
	{
		timer_stop = timer_stop_max
	}
}

switch(state)
{
	case "stop":
		velh = 0
		velv = 0
		
		image_spd = 1
		scr_animation_lenght(0, 7, true)
		
		var wall_near = place_meeting(x + 4, y, obj_collider) ||
						place_meeting(x - 4, y, obj_collider) ||
						place_meeting(x, y + 4, obj_collider) ||
						place_meeting(x, y - 4, obj_collider)
		if (wall_near)
		{
			pd = point_direction(x, y, room_width / 2, room_height / 2)
			state = "ground_attack"
		}
		
		var chance = random(100)
		if (chance < .75 + (rage * 2.5))
		{
			image_spd = 0
			state = "spin_attack"
		}
		else if (chance < 3.5 && rage = false) state = "attack"
		
		if (distance_to_object(obj_kael) > dist_kael * 1.5)
		{
			state = "moving"
		}
		break
		
	case "moving":
		image_spd = 1
		pd = point_direction(x, y, obj_kael.x, obj_kael.y)
		velh = lengthdir_x(vel, pd)
		velv = lengthdir_y(vel, pd)
		
		scr_animation_lenght(16, 23, true)
		
		var chance = random(100)
		if (distance_to_object(obj_kael) > dist_kael * 3 &&
		distance_to_object(obj_kael) < dist_kael * 4.25 &&
		chance < 5 + (rage * 5))
		{
			pd = point_direction(x, y, obj_kael.x, obj_kael.y)
			state = "ground_attack"
		}
		
		if (distance_to_object(obj_kael) < dist_kael)
		{
			state = "stop"
		}
		break
		
	case "attack":
		velh = 0
		velv = 0
		
		image_spd = 1
		scr_animation_lenght(32, 39, true)
		
		if (!instance_exists(obj_harold_axe_attack))
		{
			var att = instance_create_depth(x, y, depth, obj_harold_axe_attack)
			att.image_xscale = image_xscale * (facing_north * -2 + 1)
			att.depth = depth - global.item_depth * (facing_north * -2 + 1)
			att.image_angle = (side + sign(side % 2)) * 90
		}
		
		if (image_index >= a_start + 1)
		{
			image_spd = 1
			if (timer_a_start > 0)
			{
				image_spd = 0
				timer_a_start --
			}
		}
		if (image_index > a_end)
		{
			state = "stop"
			timer_a_start = timer_a_start_max
			instance_destroy(obj_harold_axe_attack)
		}
		break
		
	case "spin_attack":
		defense = true
		push = false
		pd = point_direction(x, y, obj_kael.x, obj_kael.y)
		
		scr_animation_lenght(48, 55, false)
		
		if (!instance_exists(obj_harold_axe_attack))
		{
			var att = instance_create_depth(x, y, depth, obj_harold_axe_spin_attack)
		}
		
		if (timer_spin_attack > 0)
		{
			var amount = .035
			image_spd = lerp(image_spd, 2, amount)
			velh = lerp(velh, lengthdir_x(vel * 1.49, pd), amount)
			velv = lerp(velv, lengthdir_y(vel * 1.49, pd), amount)
			
			timer_spin_attack --
		}
		else
		{
			var amount = .075
			image_spd = lerp(image_spd, .2, amount)
			velh = lerp(velh, .2, amount)
			velv = lerp(velv, .2, amount)
			
			if (image_spd < .25)
			{
				timer_spin_attack = timer_spin_attack_max
				instance_destroy(obj_harold_axe_spin_attack)
				state = "stop"
			}
		}
		break
		
	case "ground_attack":
		image_spd = .5
		scr_animation_lenght(56, 63, true)
		
		if (timer_ga_start > 0)
		{
			image_spd = 0
			timer_ga_start --
		}
		else
		{
			if (ga_set_vel)
			{
				velh = lengthdir_x(vel * 2.2, pd)
				velv = lengthdir_y(vel * 2.2, pd)
				ga_set_vel = false
			}
			
			if (timer_ga_middle > 0)
			{
				dtg = lerp(dtg, 50, .075)
				if (image_index > 3)
				{
					image_spd = 0
					timer_ga_middle --
				}
			}
			else
			{
				image_spd = 1.2
				dtg = lerp(dtg, 0, .1)
			}
		
			if (image_index >= a_end)
			{
				image_index = a_end
				image_spd = 0
				velh = 0
				velv = 0
			
				if (timer_ga_end = timer_ga_end_max)
				{
					var xx = x - lengthdir_x(30, side * 90 - 45)
					var yy = y - lengthdir_y(30, side * 90 - 45)
					var att = instance_create_depth(xx, yy, depth + global.item_depth, obj_harold_axe_ground_attack)
					att.image_angle = side * 90
				}
				if (timer_ga_end > 0)
				{
					timer_ga_end --
					dtg = 0
				}
				else
				{
					immune = false
					state = "stop"
					
					timer_ga_start = timer_ga_start_max
					timer_ga_end = timer_ga_end_max
					timer_ga_middle = timer_ga_middle_max
					ga_set_vel = true
				}
			}
			else immune = true
		}
		break
		
	case "back_off":
		velh = lengthdir_x(vel * 1.5, pd + 180)
		velv = lengthdir_y(vel * 1.5, pd + 180)
		
		scr_animation_lenght(16, 23, true)
		
		if (timer_back_off > 0) timer_back_off --
		else
		{
			pd = point_direction(x, y, obj_kael.x, obj_kael.y)
			state = "ground_attack"
		}
		break
		
	case "rage_animation":
		velh = 0
		velv = 0
		
		global.player_blocked = true
		scr_animation_lenght(72, 147, false)
		
		if (image_index >= a_end)
		{
			state = "stop"
			global.player_blocked = false
		}
		break
}