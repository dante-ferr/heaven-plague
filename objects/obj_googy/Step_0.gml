/// @description Insert description here
// You can write your code in this editor

event_inherited()

//Rage
if (rage)
{
	vel = start_vel * 1.2
	clones_number = 5
	
	chance_create_clone = 98.95
	chance_mockery = 0
	chance_teleport = 7
}

//Clones
if (instance_number(object_index) > 1)
{
	if (clones_exists = false)
	{
		timer_attack_ball_start_max = timer_attack_ball_start_max_wclones
		timer_attack_ball_end_max = timer_attack_ball_end_max_wclones
		
		timer_attack_ball_start = timer_attack_ball_start_max
		timer_attack_ball_end = timer_attack_ball_end_max
	}
	clones_exists = true
}
else
{
	if (clones_exists = true)
	{
		timer_attack_ball_start_max = timer_attack_ball_start_max_wnclones
		timer_attack_ball_end_max = timer_attack_ball_end_max_wnclones
		
		timer_attack_ball_start = timer_attack_ball_start_max
		timer_attack_ball_end = timer_attack_ball_end_max
	}
	clones_exists = false
}

if (clones_exists = true)
{
	if (i_am_clone)
	{
		draw_rage_symbol = dad.rage
		if (global.destroy_clone = true || hp <= 0)
		{
			instance_destroy()
		}
	}
	else
	{
		if (flashAlpha > 0) global.destroy_clone = true
	}
	
	chance_attack_ball = 0
	chance_back_off = 0
	chance_laugh = 0
	chance_teleport = 0
	chance_mockery = 0
	chance_create_clone = 101
}
else
{
	chance_attack_ball = chance_attack_ball_start
	chance_back_off = chance_back_off_start
	chance_laugh = chance_laugh_start
	chance_teleport = chance_teleport_start
	chance_mockery = chance_mockery_start
	chance_create_clone = chance_create_clone_start
}

//Dist
var max_dist = dist_kael
var medium_dist = dist_kael - 30
var min_dist = 50

var dist_to_kael = distance_to_object(obj_kael)

#region State machine
switch(state)
{
	#region Stop
	case "stop":
		velh = 0
		velv = 0
		
		image_spd = 1
		scr_animation_lenght(0, 7, true)
		
		randomize() var chance = random(100)
		
		if (chance > chance_create_clone) state = "conjuring_clone"
		else if (dist_to_kael > max_dist/* && clones_exists = false*/) //I'm away from Kael
		{
			moving_mode = "approach"
			state = "moving"
		}
		else if (dist_to_kael < min_dist) //I'm very close to Kael
		{
			if (chance < chance_laugh) state = "attack_laugh"
			else if (chance < chance_back_off)
			{
				moving_mode = "back_off"
				state = "moving"
			}
		}
		else //I'm at an intermediate distance from Kael
		{
			if (chance < chance_mockery) state = "mockery" //Mockery chance
			else if (chance < chance_attack_ball) //Attack ball chance
			{
				if (attack_ball_times >= 3 || rage)
				{
					ab_mega = true
					attack_ball_number = 3
					timer_attack_ball_start = timer_attack_ball_start_max_mega
					timer_attack_ball_end = timer_attack_ball_end_max_mega
				}
				state = "attack_ball"
			}
			else if (chance < chance_teleport) //Teleport chance
			{
				state = "teleport"
			}
		}
		
		scr_googy_room_middle_back_off()
		break
	#endregion
	
	#region Moving
	case "moving":
		switch(moving_mode)
		{
			case "approach":
				vel = start_vel
				pd = point_direction(x, y, obj_kael.x, obj_kael.y)
				break
				
			case "back_off":
				vel = start_vel * 1.65
				pd = point_direction(x, y, obj_kael.x, obj_kael.y) + 180
				break
		}
		velh = lengthdir_x(vel, pd)
		velv = lengthdir_y(vel, pd)
		
		image_spd = 1
		
		scr_animation_lenght(16, 23, true)
		
		scr_googy_room_middle_back_off()
		
		if ((dist_to_kael > medium_dist && dist_to_kael < max_dist))
		{
			vel = start_vel
			state = "stop"
		}
		break
	#endregion
	
	#region Attack laugh
	case "attack_laugh":
		velh = 0
		velv = 0
		
		image_spd = 1
		
		if (timer_attack_laugh_start > 0)
		{
			scr_animation_lenght(32, 35, true)
			timer_attack_laugh_start --
		}
		else if (timer_attack_laugh_end > 0)
		{
			scr_animation_lenght(40, 43, true)
			//Creating laugh attacks
			if (!instance_exists(obj_googy_attack_laugh))
			{
				var att = instance_create_depth(x, y, depth + global.item_depth, obj_googy_attack_laugh)
				att.image_angle = side * 90
			}
			timer_attack_laugh_end --
		}
		else
		{
			state = "stop"
			timer_attack_laugh_start = timer_attack_laugh_start_max
			timer_attack_laugh_end = timer_attack_laugh_end_max
		}
		
		break
	#endregion
	
	#region Attack ball
	case "attack_ball":
		velh = 0
		velv = 0
		
		image_spd = 1
		scr_animation_lenght(48, 59, true)
		
		//Delay
		var delay_frame = a_start + 3
		if (image_index >= delay_frame)
		{
			if (timer_attack_ball_start > 0)
			{
				timer_attack_ball_start --
				image_spd = 0
				image_index = delay_frame
			}
		}
		
		//Attacking
		var attack_frame = a_start + 7
		if (image_index = attack_frame)
		{
			for (var i = 0; i < attack_ball_number; i ++)
			{
				var att = instance_create_depth(x, y, depth + global.item_depth, obj_googy_attack_ball)
				
				var x1 = x
				var y1 = y
				var x2 = obj_kael.x + obj_kael.velh * (rage * (obj_kael.x - x) / att.vel)
				var y2 = obj_kael.y + obj_kael.velv * (rage * (obj_kael.y - y) / att.vel)
				att.pd = point_direction(x1, y1, x2, y2) + i * 20 - (20 * sign(attack_ball_number - 1))
			}
		}
		if (image_index > attack_frame)
		{
			if (timer_attack_ball_end > 0)
			{
				timer_attack_ball_end --
				image_index = attack_frame + .1
				image_spd = 0
			}
		}
		
		//Changing state
		if (image_index >= a_end)
		{
			if (clones_exists = true)
			{
				state = "teleport"
			}
			else state = "stop"
			
			attack_ball_number = 1
			
			if (attack_ball_times >= 3)
			{
				attack_ball_times = 0
			}
			else
			{
				if (clones_exists = false)
				{
					attack_ball_times ++
				}
				else
				{
					attack_ball_times = 0
				}
			}
			//show_message(tab)
			ab_mega = false
			timer_attack_ball_start = timer_attack_ball_start_max
			timer_attack_ball_end = timer_attack_ball_end_max
		}
		break
	#endregion
	
	#region Conjuring clones
	case "conjuring_clone":
		immune = true
		velh = 0
		velv = 0
		image_spd = 1
		
		scr_animation_lenght(72, 79, true)
		
		if (i_am_clone = false)
		{
			dtg = lerp(dtg, 20, .2)
		
			if (image_index = a_start + 2)
			{
				for (var i = 0; i < clones_number; i ++)
				{
					var xx = x + lengthdir_x(40, i * (360 / clones_number))
					var yy = y + lengthdir_y(40, i * (360 / clones_number))
					var clone = instance_create_depth(xx, yy, depth, object_index)
					clone.clone_id = i + 1
					clone.i_am_clone = true
					clone.dad = self
					clone.state = "conjuring_clone"
					clone.hp = 1
					clone.max_hp = 1
				}
			}
		}
		else
		{
			dtg = dad.dtg
			//image_spd = 0
			state = dad.state
			timer_conjuring_clone = dad.timer_conjuring_clone
			image_index = dad.image_index
		}
		
		//Ending state
		if (image_index >= a_end)
		{
			if (timer_conjuring_clone > 0)
			{
				image_spd = 0
				image_index = a_end
				timer_conjuring_clone --
			}
			else
			{
				timer_conjuring_clone = timer_conjuring_clone_max
				if (i_am_clone = false) state = "teleport"
			}
		}
		
		break
	#endregion
	
	#region Teleport
	case "teleport":
		//Some definitions
		immune = true
		velh = 0
		velv = 0
		
		scr_animation_lenght(88, 102, false)
		var ispd = 1.5
		
		//Teleport mode
		switch(teleport_mode)
		{
			case "disappearing":
				image_spd = ispd
				
				if (image_index > a_start + 7)
				{
					draw_shadow = false
					immune = true
				}
				if (image_index >= a_end)
				{
					image_index = a_end - .01
					image_spd = 0
					
					//Teleport position
					randomize()
					{
						if (clones_exists) //When I teleport with clones
						{
							if (!i_am_clone)
							{
								global.googy_teleport_start_angle = irandom(360)
							}
							dta_0 = global.googy_teleport_start_angle
							
							for (var i = global.googy_teleport_start_angle; i < global.googy_teleport_start_angle + 720; i ++)
							{
								var lenx = obj_kael.x + lengthdir_x(dist_teleport, i)
								var leny = obj_kael.y + lengthdir_y(dist_teleport, i)
								
								var pos_m =	position_meeting(lenx + teleport_wall_sep, leny, obj_collider) || //Right
											position_meeting(lenx, leny - teleport_wall_sep, obj_collider) || //Up
											position_meeting(lenx - teleport_wall_sep, leny, obj_collider) || //Left
											position_meeting(lenx, leny + teleport_wall_sep, obj_collider) //Down
											
								
								//if (i = 360) show_message(tele_circun_spaces)
								if (i < global.googy_teleport_start_angle + 360)
								{
									second_check = false
									if (!pos_m)
									{
										tele_circun_spaces ++
									}
								}
								else
								{
									second_check = true
									
									var tc_sep_angle = round(tele_circun_spaces / (clones_number + 1))
									if (!pos_m)
									{
										if (dta_0 = global.googy_teleport_start_angle + tc_sep_angle * clone_id)
										{
											var len = teleport_wall_sep
											var dir = point_direction(obj_kael.x, obj_kael.y, x, y)
											var x_wall_sep = lengthdir_x(len, dir)
											var y_wall_sep = lengthdir_y(len, dir)
										
											x_teleport = lenx
											y_teleport = leny
											break
										}
										
										dta_0 ++
									}
								}
							}
						}
						else //When I teleport without clones
						{
							pd = point_direction(x, y, obj_kael.x, obj_kael.y)
							for (var i = 0; i < dist_teleport; i ++)
							{
								var xx = obj_kael.x + lengthdir_x(i, pd)
								var yy = obj_kael.y + lengthdir_y(i, pd)

								var x_wall_sep = lengthdir_x(teleport_wall_sep, pd)
								var y_wall_sep = lengthdir_y(teleport_wall_sep, pd)
							
								if (position_meeting(xx, yy, obj_collider))
								{
									break
								}
							}
					
							x_teleport = xx - x_wall_sep
							y_teleport = yy - y_wall_sep
						}
					}
					
					second_check = false
					tele_circun_spaces = 0
					teleport_mode = "appearing"
				}
				
				break
				
			case "appearing":
				//Some definitions
				dtg = 0
				x = x_teleport
				y = y_teleport
				
				image_spd = -ispd
				
				if (image_index < a_start + 7)
				{
					draw_shadow = true
					immune = false
				}
				if (image_index <= a_start)
				{
					dtg = 0
					
					teleport_mode = "disappearing"
					immune = false
					teleport_collide = false
					
					if (clones_exists)
					{
						var chance = random(100)
						if (chance < 60) state = "attack_ball"
						else if (chance < 100) state = "mockery"
					}
					else
					{
						state = "stop"
					}
				}
				break
		}
		break
	#endregion
	
	#region Mockery
	case "mockery":
		//Some definitions
		velh = 0
		velv = 0
		image_spd = 1
			
		scr_animation_lenght(104, 111, false)
		
		//Changing the state
		if (timer_mockery > 0) timer_mockery --
		if (timer_mockery <= 0 || (dist_to_kael < min_dist * 1.2 && clones_exists = false))
		{
			timer_mockery = timer_mockery_max
			randomize()
			{
				if (clones_exists)
				{
					teleport_mode = "disappearing"
					
					scr_googy_teleport_after_mockery()
				}
				else
				{
					var chance = random(100)
					if (chance < 66)
					{
						scr_googy_teleport_after_mockery()
					}
					else state = "stop"
				}
			}
		}
			
		break
	#endregion
}
#endregion