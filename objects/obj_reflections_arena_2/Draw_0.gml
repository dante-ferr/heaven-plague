/// @description Insert description here
// You can write your code in this editor

//Clouds
if (surface_exists(clouds_1) && surface_exists(clouds_2))
{
	for (var i = 0; i < 2; i ++)
	{
		//Drawing clouds
		if (cloud_2_pos < global.cam_w) cloud_2_pos += 0.1
		else cloud_2_pos = 0
	
		if (cloud_1_pos < global.cam_w) cloud_1_pos += 0.058
		else cloud_1_pos = 0
		
		var cloud_pos = [cloud_1_pos, cloud_2_pos]
		
		var w = global.cam_w - cloud_pos[i]
		var h = surface_get_height(c_surface[i])
		draw_surface_part(c_surface[i], 0, 0, w, h, global.cam_x + cloud_pos[i], global.cam_y)
		
		var lft = w
		var w = cloud_pos[i]
		draw_surface_part(c_surface[i], lft, 0, w, h, global.cam_x, global.cam_y)
	}
}
else
{
	clouds_1 = surface_create(global.cam_w, global.cam_h)
	clouds_2 = surface_create(global.cam_w, global.cam_h)

	c_surface = [clouds_2, clouds_1]
	var ccc = [0.03, 0.0175]
	var c_size = [.7, 1]
	var c_alpha = [1, 1]

	for (var k = 0; k < 2; k ++)
	{
		surface_set_target(c_surface[k])
		randomize()
		var i_max = surface_get_width(c_surface[k]) - sprite_get_width(spr_reflections_arena_2)
		var j_max = surface_get_height(c_surface[k]) - sprite_get_height(spr_reflections_arena_2)
	
		for (var i = 0; i < i_max; i ++)
		{
			for (var j = 0; j < j_max; j ++)
			{
				var rand_clou = irandom(4)
				var chance_create_clou = random(100)
				
				var xx = i
				var yy = j
				
				if (chance_create_clou < ccc[k])
				{
					draw_sprite_ext(spr_reflections_arena_2, rand_clou, xx, yy, c_size[k], c_size[k], 0, c_white, c_alpha[k])
				}
			}
		}
		surface_reset_target()
	}
}