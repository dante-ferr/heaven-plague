///@arg target
///@arg damage
///@arg push
///@arg strong

function scr_damage(argument0, argument1, argument2, argument3) {
	randomize()

	//If there are a collision with the target
	target = instance_place(x, y, argument0)
	if (target)
	{
		//Verify if the target is on my immune list
		il = ds_list_find_index(immune_list, target)
	
		//If the target doesn't have immunity
		if (target.immune = false && il = -1)
		{
			target.damage_provocative = self
		
			//Immunity
			ds_list_add(immune_list, target)
			
			//If the target is defending
			var a1 = target.image_angle
			var a2 = point_direction(target.x, target.y, x, y)

			if (target.defense = true &&
			angle_difference(a1, a2) < 45 &&
			argument3 = false)
			{
				blocked = true
				target_shield = true

				//Affecting the target
				with (target)
				{
					//Metal particle
					instance_create_depth(x, y, depth - 1, obj_metal_particle)
				
					//Push
					if (push)
					{
						scr_push(argument2 / 2.2, point_direction(damage_provocative.x, damage_provocative.y, x, y))
					}
				
					//Hp display
					var shd = instance_create_depth(x, y, depth - 100, obj_hp_display)
					shd.dad = self
					shd.display = "block"
				
					//If the target is Kael
					if (object_index = obj_kael)
					{
						alarm[0] = timer_break_shield
					}
				}
			}
			else //If the target isn't defending
			{
				target_damage = true
				
				with (target)
				{
					hp -= argument1
					flashAlpha = .9
				
					//Hp display
					var shd = instance_create_depth(x, y, depth - 100, obj_hp_display)
					shd.dad = self
					shd.hp = argument1
					shd.display = "damage"
				
					//Push
					if (push)
					{
						scr_push(argument2, point_direction(damage_provocative.x, damage_provocative.y, x, y))
					}
				
					//Blood
					repeat (irandom_range(argument1 / 29, argument1 / 25))
					{
						instance_create_depth(x, y, depth, obj_blood_particle)
					}
				}
			}
		}
	}
}
