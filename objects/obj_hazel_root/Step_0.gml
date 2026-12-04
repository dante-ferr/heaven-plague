/// @description Insert description here
// You can write your code in this editor

var frame = image_number - 1
if (image_index > frame)
{
	if (timer_last_frame > 0)
	{
		image_index = frame
		timer_last_frame --
	}
	else
	{
		disappearing = true
		image_spd *= -1
	}
}

if (disappearing = true)
{
	if (image_index <= 0)
	{
		instance_destroy()
	}
}