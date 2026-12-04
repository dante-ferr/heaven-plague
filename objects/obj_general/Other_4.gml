/// @description Insert description here
// You can write your code in this editor

//instance_create_layer(0, 0, layer, obj_joystick)

//Creating the current boss instance and going to his room
var his_rm = asset_get_index("rm_" + global.boss[# global.current_level, 1])
if (room != his_rm)
{
	room_goto(his_rm)
}
else
{
	instance_create_depth(room_width / 2, room_height / 2, obj_kael.depth, global.boss[# global.current_level, 0])
}

//Creating control objects
instance_create_layer(obj_kael.x, obj_kael.y, layer, obj_camera)

//Depth chunks
global.dc_size = 5
global.depth_dif = 100
var rh = room_height
var chunks_number = ceil(rh / global.dc_size)

global.depth_chunk = ds_grid_create(1, chunks_number)

for (var i = chunks_number; i > 0; i --)
{
	global.depth_chunk[0, i] = i * global.dc_size
	global.depth_chunk[1, i] = -i * global.depth_dif
}

////////////////Room State Machine
switch(room)
{
	case rm_arena_2:
		instance_create_layer(0, 0, "reflections", obj_reflections_arena_2)
		/*randomize()
		cl_w = sprite_get_width(spr_reflections_arena_2)
		cl_h = sprite_get_height(spr_reflections_arena_2)
		
		var qtt = irandom_range(20, 30)
		repeat(qtt)
		{
			var dist = random_range(1, .2)
			var xx = random_range(global.cam_x - cl_w, global.cam_x + global.cam_w)
			var yy = random_range(global.cam_y - cl_h, global.cam_y + global.cam_h)
			
			var cloud = instance_create_layer(-1000, -1000, "reflections", obj_arena_2_cloud)
			cloud.xx = xx
			cloud.yy = yy
			cloud.dist = dist
		}*/
		
		break
}

//Room Type
switch(global.room_type)
{
	case "arena":
		
		break
}

////////////////Creating audience
var grandstand_xstart, grandstand_xend, grandstand_ystart, grandstand_yend,
min_dist, chance_create_aud

min_dist = 32

for (var k = 0; k < 4; k ++)
{
	switch(k)
	{
		case 0:
			//Left grandstand - side = 0
			grandstand_xstart = .5//0
			grandstand_xend = grandstand_xstart + 3//112
			grandstand_ystart = 3.5//3//112
			grandstand_yend = grandstand_ystart + 18//592
			break
			
		case 1:
			//Bottom grandstand - side = 1
			grandstand_xstart = 4//3//112
			grandstand_xend = grandstand_xstart + 18//592
			grandstand_ystart = 22.75//22//704
			grandstand_yend = grandstand_ystart + 3//112
			break
			
		case 2:
			//Right grandstand - side = 2
			grandstand_xstart = 23//22//704
			grandstand_xend = grandstand_xstart + 3//112
			grandstand_ystart = 3.5//3//112
			grandstand_yend = grandstand_ystart + 18//592
			break
			
		case 3:
			//Top grandstand - side = 3
			grandstand_xstart = 4//3//112
			grandstand_xend = grandstand_xstart + 18//592
			grandstand_ystart = .3//0
			grandstand_yend = grandstand_ystart + 3//112
			break
	}
	for (var i = grandstand_xstart/* / min_dist*/; i < grandstand_xend/* / min_dist*/; i ++)
	{
		for (var j = grandstand_ystart/* / min_dist*/; j < grandstand_yend/* / min_dist*/; j ++)
		{
			//Creating Audience
			randomize() chance_create_aud = random(100)
			
			if (chance_create_aud < 60)
			{
				var xx = i * min_dist
				var yy = j * min_dist
				//show_message("xx: " + string(xx))
				//show_message("yy: " + string(yy))
				
				//var aud = instance_create_depth(xx, yy, 0, asset_get_index("obj_audience_" + global.boss[# global.current_level, 1]))
				//aud.type = irandom_range(0, 3)
				//aud.side = k
				
			}
		}
	}
}