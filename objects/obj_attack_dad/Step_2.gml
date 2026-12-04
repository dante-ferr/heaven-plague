/// @description Insert description here
// You can write your code in this editor

event_inherited()

var dam = [target_damage, target_shield]

for (var i = 0; i < 2; i ++)
{
	if (dam[i])
	{
		scr_camera_shake(shake_power[i], shake_time[i])
	}
}

target_damage = false
target_shield = false