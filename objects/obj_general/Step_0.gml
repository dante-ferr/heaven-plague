/// @description Insert description here
// You can write your code in this editor

global.cam_x = camera_get_view_x(cam)
global.cam_y = camera_get_view_y(cam)

switch(room)
{
	case rm_arena_1:
		global.current_arena = 1
		/*//Creating fires
		
		for (var i = 0; i < 4; i ++)
		{
			var torch_x, torch_y, torch_size, chance
			torch_x = [116, 690, 116, 690]
			torch_y = [116, 116, 690, 690]
			torch_size = 10
			
			chance = random(100)
			
			if (chance < 50)
			{
				var xx = torch_x[i] + irandom(torch_size)
				var yy = torch_y[i] + irandom(torch_size)
				instance_create_depth(xx, yy, 0, obj_fire_particle)
			}
		}*/
		break
		
	case rm_arena_2:
		global.current_arena = 2
		randomize()
		/*
		//Clouds
		var dist = random_range(1, .2)
		var ccc = 13 * dist
		var chance = random(100)
		
		if (chance < ccc)
		{
			var xx = global.cam_x - cl_w * 2
			var yy = random_range(global.cam_y - cl_h / 2, global.cam_y + global.cam_h - cl_h / 2)
			
			var cloud = instance_create_layer(-1000, -1000, "reflections", obj_arena_2_cloud)
			cloud.dist = dist
			cloud.xx = xx
			cloud.yy = yy
		}*/
		
		//Leafes
		var chance = random(100)
		
		if (chance < chance_create_leaf)
		{
			var spr_w = sprite_get_width(spr_leaf)
			
			var x1 = /*random_range(global.cam_x - spr_w, global.cam_x + global.cam_w)*/random_range(-spr_w, room_width)
			var y1 = /*global.cam_y - spr_w*/-spr_w
			var x2 = /*global.cam_x - spr_w*/-spr_w
			var y2 = /*random_range(global.cam_y - spr_w, global.cam_y + global.cam_h)*/random_range(-spr_w, room_height)
			
			var xx = [x1, x2]
			var yy = [y1, y2]
			var rand_side = irandom(1)
			
			var l = instance_create_depth(0, 0, -1000, obj_leaf)
			l.xst = xx[rand_side]
			l.yst = yy[rand_side]
		}
		break
}