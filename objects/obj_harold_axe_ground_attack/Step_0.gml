/// @description Insert description here
// You can write your code in this editor

//Damage
if (blocked = false)
{
	scr_damage(obj_kael, 500, 3, false)
}

if (target_damage)
{
	with (target)
	{
		scr_stun(60)
		scr_jump(10)
	}
	target_damage = false
}