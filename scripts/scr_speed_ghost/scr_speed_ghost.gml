///@arg ghost_number
///@arg image_index
function scr_speed_ghost(argument0, argument1) {

	for (var i = 0; i < argument0; i ++)
	{
		var ghost_dist_x = abs(velh * i) * 2
		var ghost_dist_y = abs(velv * i) * 2
			
		draw_sprite_ext(sprite_index, argument1,
		x - lengthdir_x(ghost_dist_x, point_direction(x, y, x + velh, y + velv)),
		y - lengthdir_y(ghost_dist_y, point_direction(x, y, x + velh, y + velv)),
		1, 1, image_angle, c_white, .4)
	}


}
