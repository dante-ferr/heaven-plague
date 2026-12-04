/// @description Insert description here
// You can write your code in this editor

if (life > 0)
{
	life --
}
else
{
	if (image_alpha > 0)
	{
		image_alpha -= .05
	}
	else
	{
		instance_destroy()
	}
}

if (image_index >= image_number - 1)
{
	image_spd = 0
	image_index = image_number - 1
}