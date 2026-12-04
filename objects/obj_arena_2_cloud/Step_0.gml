/// @description Insert description here
// You can write your code in this editor

velh = 0.15 * dist
image_alpha = 1 * dist
image_xscale = 1.15 * dist
image_yscale = 1.15 * dist

xx += velh
x = xx + global.cam_x
y = yy + global.cam_y

if (x > global.cam_x + 1000)
{
	instance_destroy()
}