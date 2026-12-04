///@arg space
function scr_wall_near(argument0) {

	var wall_near = place_meeting(x + argument0, y, obj_collider) ||
					place_meeting(x - argument0, y, obj_collider) ||
					place_meeting(x, y + argument0, obj_collider) ||
					place_meeting(x, y - argument0, obj_collider)
				
	return(wall_near)



}
