/// @description Insert description here
// You can write your code in this editor

event_inherited()

//Side
switch(side)
{
	case 0:
		ast = 0
		break
		
	case 1:
		ast = totalof_frames
		break
		
	case 2:
		ast = 0
		image_xscale = -1
		break
		
	case 3:
		ast = totalof_frames * 2
		break
}

//Animatio start and end
a_start = ast + (type * 3 * totalof_frames)
a_end = a_start + totalof_frames

//Choosing start frame
if (choose_random_start_frame = true)
{
	image_index = random_range(a_start, a_end)
	choose_random_start_frame = false
}