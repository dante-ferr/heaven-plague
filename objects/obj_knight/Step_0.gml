/// @description Insert description here
// You can write your code in this editor

event_inherited()

//Some variables
kael_pd = point_direction(x, y, obj_kael.x, obj_kael.y)
distance_to_kael = distance_to_object(obj_kael)

//Wall near
if (state = "stop" || state = "moving")
{
	if (scr_wall_near(20))
	{
		state = "dash"
		dash_dir = point_direction(x, y, room_width / 2, room_height / 2)
	}
}

//God Blessing changes
if (has_received_gb)
{
	vel = gb_vel
}

image_spd = 1

////////////////Actions
//When stop near kael actions
wsnka[# 0, 0] = "magic_attack"
wsnka[# 1, 0] = "charging_spin_attack"
wsnka[# 2, 0] = "backoff_dash"
wsnka[# 3, 0] = "sword_attack"
wsnka[# 4, 0] = "dash"
wsnka[# 5, 0] = "shield_attack"

if (has_received_gb)
{
	wsnka[# 0, 1] = .5
	wsnka[# 1, 1] = .6
	wsnka[# 2, 1] = .15
	wsnka[# 3, 1] = .6
	wsnka[# 4, 1] = .5
	wsnka[# 5, 1] = .6
}
else
{
	wsnka[# 0, 1] = .2
	wsnka[# 1, 1] = .6
	wsnka[# 2, 1] = .15
	wsnka[# 3, 1] = .5
	wsnka[# 4, 1] = .3
	wsnka[# 5, 1] = .6
}

//When stop stunned kael actions
wsska[# 0, 0] = "magic_attack"
wsska[# 1, 0] = "dash"
wsska[# 2, 0] = "stop"

wsska[# 0, 1] = 35
wsska[# 1, 1] = 40
wsska[# 2, 1] = 25

//When moving far kael actions
wmfka[# 0, 0] = "magic_attack"
wmfka[# 1, 0] = "dash"

wmfka[# 0, 1] = .55
wmfka[# 1, 1] = 1.3

//When dash end near kael actions
wdenka[# 0, 0] = "sword_attack"
wdenka[# 1, 0] = "dash"

wdenka[# 0, 1] = 80
wdenka[# 1, 1] = 20

//When defense end near kael actions
wdefnka[# 0, 0] = "sword_attack"
wdefnka[# 1, 0] = "stop"
wdefnka[# 2, 0] = "dash"
wdefnka[# 3, 0] = "backoff_dash"
wdefnka[# 4, 0] = "charging_spin_attack"
wdefnka[# 5, 0] = "shield_attack"

if (has_received_gb)
{
	wdefnka[# 0, 1] = 10
	wdefnka[# 1, 1] = 10
	wdefnka[# 2, 1] = 10
	wdefnka[# 3, 1] = 15
	wdefnka[# 4, 1] = 20
	wdefnka[# 5, 1] = 30
}
else
{
	wdefnka[# 0, 1] = 30//20
	wdefnka[# 1, 1] = 15
	wdefnka[# 2, 1] = 15//10
	wdefnka[# 3, 1] = 20//15
	wdefnka[# 4, 1] = 20//10
	wdefnka[# 5, 1] = 0//30
}

////////////State machine
switch(state)
{
	#region stop
	case "stop":
		//Speed
		velh = 0
		velv = 0
		
		//Defense
		defense = true
		
		//Image
		image_spd = 1
		scr_animation_lenght(0, 7, true)
		
		//Changing state
		if (obj_kael.state = "stunned")
		{
			scr_state_change_chance(wsska)
		}
		else
		{
			if (distance_to_kael < dist_kael)
			{
				scr_state_change_chance(wsnka)
				if (obj_kael.state = "attack")
				{
					state = "defense"
				}
			}
			else
			{
				state = "moving"
			}
		}
		
		//Receiving god blessing
		if (hp < max_hp / 2 &&
		has_received_gb = false)
		{
			has_received_gb = true
			state = "god_blessing"
		}
		
		break
		#endregion
	
	#region moving
	case "moving":
		//Speed
		dir = kael_pd
		velh = lengthdir_x(vel, dir)
		velv = lengthdir_y(vel, dir)
		
		//Defense
		defense = true
		
		//Image
		image_spd = 1
		scr_animation_lenght(16, 23, true)
		
		//Changing state
		if (distance_to_kael < dist_kael)
		{
			state = "stop"
		}
		else
		{
			scr_state_change_chance(wmfka)
		}
		
		if (distance_to_kael < dist_kael * 1.25)
		{
			if (obj_kael.state = "attack")
			{
				state = "defense"
			}
		}
		break
		#endregion
		
	#region defense
	case "defense":
		//Speed
		velh = 0
		velv = 0
		
		//Image
		image_spd = 1
		scr_animation_lenght(32, 39, true)
		
		//Defense
		defense = true
		
		//Changing state
		var frame = 4
		if (image_index > frame)
		{
			if (obj_kael.state != "attack")
			{
				if (timer_defense > 0)
				{
					timer_defense --
					image_index = frame
					image_spd = 0
				}
			}
			else
			{
				scr_direction(kael_pd)
				timer_defense = timer_defense_max
			}
		}
		
		if (image_index >= a_end)
		{
			scr_state_change_chance(wdefnka)
			timer_defense = timer_defense_max
		}
		break
	#endregion
	
	#region sword_attack
	case "sword_attack":
		//Speed
		velh = 0
		velv = 0
		
		//Image
		image_spd = .9
		scr_animation_lenght(48, 67, true)
		
		//Changing state
		if (!instance_exists(obj_knight_sword))
		{
			sw = instance_create_depth(x, y, depth, obj_knight_sword)
		}
		else
		{
			sw.side = side
			sw.image_spd = image_spd
			
			var frame = a_start + 9
			if (image_index > frame)
			{
				if (timer_sword_attack > 0)
				{
					image_index = frame
					image_spd = 0
					timer_sword_attack --
					
				}
			}
			if (image_index >= a_end)
			{
				timer_sword_attack = timer_sword_attack_max
				instance_destroy(obj_knight_sword)
				state = "stop"
			}
		}
		break
	#endregion
	
	#region charging_spin_attack
	case "charging_spin_attack":
		//Speed
		velh = 0
		velv = 0
		
		//Image
		image_spd = .75
		scr_animation_lenght(88, 95, false)
		
		if (image_index > a_end)
		{
			if (timer_charge_spin_attack > 0)
			{
				image_index = a_end
				image_spd = 0
				timer_charge_spin_attack --
			}
			else
			{
				timer_charge_spin_attack = timer_charge_spin_attack_max
				state = "spin_attack"
			}
		}
		break
	#endregion
	
	#region spin_attack
	case "spin_attack":
		//Speed
		dir = point_direction(x, y, obj_kael.x, obj_kael.y)
		velh = lengthdir_x(spin_attack_vel, dir)
		velv = lengthdir_y(spin_attack_vel, dir)
		
		//Defense
		defense = true
		
		//Image
		image_spd = 2
		scr_animation_lenght(96, 104, false)
		
		//Creating attack
		if (!instance_exists(obj_knight_spin_attack))
		{
			instance_create_depth(x, y, depth, obj_knight_spin_attack)
		}
		
		//Timer
		if (timer_spin_attack > 0)
		{
			timer_spin_attack --
		}
		else
		{
			instance_destroy(obj_knight_spin_attack)
			
			defense = false
			state = "stop"
			timer_spin_attack = timer_spin_attack_max
		}
		break
	#endregion
		
	#region magic_attack
	case "magic_attack":
		//Speed
		velh = 0
		velv = 0
		
		//Image
		image_spd = 1
		scr_animation_lenght(104, 119, true)
		
		//Changing state
		if (image_index >= a_end)
		{
			image_index = a_end
			image_spd = 0
				
			if (timer_magic_attack > 0)
			{
				timer_magic_attack --
			}
			else
			{
				timer_magic_attack = timer_magic_attack_max
				instance_destroy(obj_knight_sword)
				create_ma = true
				state = "stop"
			}
		}
		else //Creating attack
		{
			if (create_ma && image_index > a_start + 11)
			{
				var ma = instance_create_depth(x, y + 14, depth, obj_knight_magic_attack)
				ma.dir = point_direction(x, y, obj_kael.x, obj_kael.y)
				create_ma = false
			}
		}
		break
	#endregion
		
	#region dash
	case "dash":
		//Image
		image_spd = 1
		scr_animation_lenght(136, 136, true)
		
		if (dash_dir = noone)
		{
			if (distance_to_kael < desv_dist)
			{
				var desv = random_range(42, 57)
				var dire = choose(kael_pd - desv, kael_pd + desv)
			}
			else
			{
				dire = kael_pd
			}
		}
		else
		{
			dire = dash_dir
		}
		scr_knight_dash(dire)
		break
	#endregion
	
	#region backoff_dash
	case "backoff_dash":
		//Image
		image_spd = 1
		scr_animation_lenght(137, 137, true)
	
		scr_knight_dash(kael_pd + 180)
		break
	#endregion
		
	#region shield_attack
	case "shield_attack":
		//Speed
		velh = 0
		velv = 0
		
		//Image
		image_spd = .85
		scr_animation_lenght(146, 161, true)
		
		//Creating attack
		if (image_index >= a_start + 9 && create_shield_attack)
		{
			sh_a = instance_create_depth(x, y, depth, obj_knight_shield_attack)
			sh_a.image_angle = side * 90 - 45
			create_shield_attack = false
		}
		
		//Changing state
		if (image_index >= a_end)
		{
			instance_destroy(sh_a)
			state = "stop"
			create_shield_attack = true
		}
		break
	#endregion
	
	#region god_blessing
	case "god_blessing":
		//Speed
		velh = 0
		velv = 0
		
		//Player blocked
		global.player_blocked = true
		
		//Image
		image_spd = 1
		scr_animation_lenght(138, 146, false)
		
		if (gb_aura_size < sprite_height)
		{
			gb_aura_size += 1
		}
		
		var frame = a_start + 5
		if (image_index >= frame && timer_god_blessing > 0)
		{
			image_spd = 0
			image_index = frame
			
			if (timer_god_blessing > 0)
			{
				timer_god_blessing --
			}
		}
		
		//Changing state
		if (image_index > a_end)
		{
			global.player_blocked = false
			state = "stop"
		}
		break
	#endregion
}

if (state != "defense" && state != "charging_spin_attack")
{
	image_spd *= (has_received_gb * .2) + 1
}