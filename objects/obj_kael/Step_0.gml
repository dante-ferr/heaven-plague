/// @description Insert description here
// You can write your code in this editor

event_inherited()

sprite_index = asset_get_index("spr_kael_a" + string(global.current_arena))

//Vel
/*if (obj_joystick.being_held)
{
	var vel_h = lengthdir_x(vel, point_direction(obj_joystick.constant_x, obj_joystick.constant_y, obj_joystick.x, obj_joystick.y))
	var vel_v = lengthdir_y(vel, point_direction(obj_joystick.constant_x, obj_joystick.constant_y, obj_joystick.x, obj_joystick.y))
}
else
{
	vel_h = 0
	vel_v = 0
}*/

right = keyboard_check(vk_numpad6) //keyboard_check(vk_right)
up = keyboard_check(vk_numpad8) //keyboard_check(vk_up)
left = keyboard_check(vk_numpad4) //keyboard_check(vk_left)
down = keyboard_check(vk_numpad5) //keyboard_check(vk_down)

attack = keyboard_check_pressed(ord("Z"))
key_defense = keyboard_check_pressed(ord("X"))
key_defense_r = keyboard_check_released(ord("X"))
key_dash = keyboard_check_pressed(ord("C"))

space = keyboard_check_pressed(vk_space)

var keys = [right, right && up, up, up && left, left, left && down, down, down && right]

//Speed
if (global.player_blocked = false)
{
	var vel_h = (right - left) * vel
	var vel_v = (down - up) * vel
}
else
{
	var vel_h = 0
	var vel_v = 0
}

if (right && up || up && left ||
left && down || down && right)
{
	dn = 1.0625
}
else dn = 1

velh = lerp(velh, vel_h / (dn), desli)
velv = lerp(velv, vel_v / (dn), desli)

//Target
if (space)
{
	target = !target
}

//Changing state
if (state = "stop" || state = "moving")
{
	var mov = right || left || up || down
	if (mov)
	{
		state = "moving"
	}
	else
	{
		state = "stop"
	}
	
	//Attack
	if (timer_attack <= 0)
	{
		if (attack)
		{
			//sprite_index = spr_kael_attack
			timer_attack = timer_attack_max
			s = instance_create_depth(x, y, depth, obj_kael_sword)
			s.dad = self
			state = "attack"
		}
	}
	
	//Defense
	if (timer_shield <= 0)
	{
		if (key_defense)
		{
			state = "defense"
		}
	}
	
	//Dash
	if (cooldown_dash <= 0)
	{
		if (key_dash)
		{
			for (var i = 0; i < array_length_1d(keys); i ++)
			{
				if (keys[i])
				{
					pd = i * 45
					if (i % 2 != 0) break
				}
			}
			var dd = instance_create_depth(x, y, depth, obj_dirt_dust_1)
			dd.dad = self
			cooldown_dash = cooldown_dash_max
			state = "dash"
		}
	}
}

//Timers
if (timer_attack > 0) timer_attack --
if (timer_shield > 0) timer_shield --
if (cooldown_dash > 0) cooldown_dash --

//Angle
if (state = "moving" || state = "dash")
{
	image_angle += angle_difference(point_direction(x, y, x + vel_h, y + vel_v), image_angle) * .2
}

//Immunity
if (immune)
{
	if (timer_immune > 0)
	{
		timer_immune --
		if (timer_flash > 0)
		{
			timer_flash --
		}
		else
		{
			timer_flash = timer_flash_max
			flashAlpha = 1
		}
	}
	else
	{
		immune = false
		timer_immune = timer_immune_max
		timer_flash = timer_flash_max
	}
}

//Target
if (target = false || !instance_exists(adversary))
{
	adversary = noone
	adversary_x = x
	adversary_y = y
}
if (target = true)
{
	adversary = instance_nearest(x, y, obj_enemy_dad)
	var amount = .0275
	
	adversary_x = lerp(adversary_x, adversary.x, amount)
	adversary_y = lerp(adversary_y, adversary.y, amount)
	
	if (state = "attack" || state = "defense")
	{
		image_angle = point_direction(x, y, adversary.x, adversary.y)
	}
}

//State machine
switch(state)
{
	case "stop":
		image_spd = 200
		a_start = 0
		a_end = 3
		break
		
	case "moving":
		//Animation
		image_spd = 150
		a_start = 4
		a_end = 11
		break
		
	case "attack":
		//Animation
		image_spd = 100
		a_start = 14
		a_end = 18
		
		//Speed
		velh = 0
		velv = 0
		
		//Changing state
		if (image_index >= a_end)
		{
			state = "stop"
		}
		
		break
		
	case "defense":
		//Animation
		image_spd = 75
		a_start = 12
		a_end = 13
		
		if (image_index >= a_end)
		{
			image_speed = 0
			defense = true
			image_index = a_end
		}
		
		//Speed
		velh = 0
		velv = 0
			
		//Changing state
		if (key_defense_r)
		{
			timer_shield = timer_shield_max
			state = "stop"
		}
		break
		
	case "dash":
		//Animation
		a_start = 19
		a_end = 19
		
		//Speed and ending dash
		if (timer_dash_start > 0)
		{
			timer_dash_start --
			velh = lengthdir_x(dash_vel, pd)
			velv = lengthdir_y(dash_vel, pd)
		}
		else
		{
			var amount = .1
			velh = lerp(velh, 0, amount)
			velv = lerp(velv, 0, amount)
			
			if (timer_dash_end > 0) timer_dash_end --
			else
			{
				timer_dash_start = timer_dash_start_max
				timer_dash_end = timer_dash_end_max
				
				state = "stop"
			}
		}
		break
		
	case "stunned":
		a_start = 0
		a_end = 3
		break
}

if (state != "attack")
{
	instance_destroy(obj_kael_sword)
}