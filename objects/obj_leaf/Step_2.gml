/// @description Insert description here
// You can write your code in this editor

event_inherited()

var cam = view_camera[0]
var cam_x = lerp(0, camera_get_view_x(cam), 0)
var cam_y = lerp(0, camera_get_view_y(cam), 0)
var cam_w = camera_get_view_width(cam)
var cam_h = camera_get_view_height(cam)

dist_x += velh
dist_y += velv

x = xst + dist_x + cam_x
y = yst + dist_y + cam_y

if (x > room_width + 100 || y > room_height + 100)
{
	instance_destroy()
}

image_speed = image_spd