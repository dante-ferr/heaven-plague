/// @description Insert description here
// You can write your code in this editor

event_inherited()

if (state != "dash")
{
	kael_dir = point_direction(x, y, obj_kael.x, obj_kael.y)
	op_kael_dir = point_direction(obj_kael.x, obj_kael.y, x, y)
}

switch(stage)
{
	#region Stage 1
	case 1:
		
		switch(state)
		{
			case "stop":
				//Image
				image_spd = 200
				a_start = 0
				a_end = 3
				
				image_angle = kael_dir
				
				//Speed
				velh = 0
				velv = 0
				
				//Switching state
				var act = ["axe_attack", "dash"]
				var ch = [3, 1]
				var scc = scr_state_change_chance(act, ch)
				
				if (scc = "dash")
				{
					dir = op_kael_dir
				}
				
				if (distance_to_kael > dist_kael)
				{
					state = "moving"
				}
				break
			
			case "moving":
				//Image
				image_spd = 150
				a_start = 4
				a_end = 11
				
				image_angle = kael_dir
				
				//Speed
				dir = kael_dir
				velh = lengthdir_x(vel, dir)
				velv = lengthdir_y(vel, dir)
				
				//Switching state
				var act = ["root_attack", "dash"]
				var ch = [2, 1]
				var scc = scr_state_change_chance(act, ch)
				if (scc = "dash")
				{
					dir = kael_dir
				}
				
				if (distance_to_kael <= dist_kael)
				{
					state = "stop"
				}
				break
				
			case "axe_attack":
				//Image
				image_spd = 100
				a_start = 12
				a_end = 21
				
				image_angle = kael_dir
				
				//Speed
				velh = 0
				velv = 0
				
				if (!instance_exists(obj_hazel_axe_attack))
				{
					var aa = instance_create_layer(x, y, "entities", obj_hazel_axe_attack)
					aa.dad = self
				}
				
				if ((image_index > a_start + 2 && image_index < a_start + 2.5) ||
				(image_index > a_start + 6 && image_index < a_start + 6.5))
				{
					scr_push(4, image_angle)
				}
				
				if (image_index > a_end)
				{
					state = "stop"
				}
				break
			
			case "dash":
				//Image
				image_spd = 100
				a_start = 21
				a_end = 21
				
				//Making dash and changing the state
				var dsh = scr_dash(dash_vel, dir)
				if (dsh = "finished")
				{
					if (dir = kael_dir)
					{
						state = "stop"
					}
					else
					{
						var act = ["root_attack", "dash"]
						var ch = [85, 15]
						var scc = scr_state_change_chance(act, ch)
					}
				}
				break
			
			case "root_attack":
				//Image
				image_spd = 100
				a_start = 22
				a_end = 30
				
				//Speed
				velh = 0
				velv = 0
				
				//Creating root
				if (save_kael_pos_root = true)
				{
					kael_pos_root_x = obj_kael.x + lengthdir_x(50, kael_dir)
					kael_pos_root_y = obj_kael.y + lengthdir_y(50, kael_dir)
					
					root_x = x
					root_y = y
					
					alarm[0] = 5
					save_kael_pos_root = false
				}
				
				image_angle = point_direction(x, y, kael_pos_root_x, kael_pos_root_y)
				
				if (sqrt(sqr(kael_pos_root_x - root_x) + sqr(kael_pos_root_y - root_y)) < 10 &&
				root_created = false)
				{
					instance_create_layer(root_x, root_y, "entities", obj_hazel_root)
					root_created = true
				}
				else
				{
					var len = 6
					var dire = point_direction(x, y, kael_pos_root_x, kael_pos_root_y)
					root_x += lengthdir_x(len, dire)
					root_y += lengthdir_y(len, dire)
				}
				
				//Changing state
				if (image_index > a_end)
				{
					save_kael_pos_root = true
					root_created = false
					
					state = "stop"
				}
				break
		}
		break
	#endregion
	
	#region Stage 2
	case 2:
		
		switch(state)
		{
			case "transformation":
				a_start = 31
				a_end = 39
				
				break
				
			case "stop":
				a_start = 40
				a_end = 43
				
				break
			
			case "moving":
				a_start = 44
				a_end = 51
				
				break
				
			case "axe_attack":
				a_start = 52
				a_end = 60
				
				break
				
			case "tree_punch":
				a_start = 61
				a_end = 70
				
				break
				
			case "root_attack":
				a_start = 71
				a_end = 79
				
				break
				
			case "hazelnut_attack":
				a_start = 80
				a_end = 87
				
				break
		}
		break

	#endregion
	
	#region Stage 3
	case 3:
		
		
		switch(state)
		{
			case "transformation":
				a_start = 88
				a_end = 98
				
				break
				
			case "stop":
				a_start = 99
				a_end = 106
				
				break
		}
		break
	#endregion
}