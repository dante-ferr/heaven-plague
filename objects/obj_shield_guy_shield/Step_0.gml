/// @description Insert description here
// You can write your code in this editor

scr_depth_set(obj_enemy_dad, global.item_depth)

life_timer --

if (life_timer = life_timer_max / 2 || place_meeting(x, y, obj_collider))
{
	if (inv_spd = false)
	{
		vel_h *= -1
		vel_v *= -1
		state = "back"
		inv_spd = true
	}
}

velh = lerp(velh, vel_h, .05)
velv = lerp(velv, vel_v, .05)

x += velh
y += velv

//Damage
if (blocked = false)
{
	scr_damage(obj_kael, 500, 4, true)
}