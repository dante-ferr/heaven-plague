/// @description Insert description here
// You can write your code in this editor

//Constant place
constant_x = camera_get_view_x(view_camera[0]) + 64
constant_y = camera_get_view_y(view_camera[0]) + 208

//Finger interaction
var down_finger = mouse_check_button(mb_left)// || device_mouse_check_button(0, ev_global_gesture_dragging)
var on_finger = position_meeting(mouse_x, mouse_y, self)
if (down_finger)
{
	if (on_finger) being_held = true
}
else being_held = false

if (being_held)
{
	finger_x = mouse_x// || device_mouse_x(0)
	finger_y = mouse_y// || device_mouse_y(0)
}
else
{
	finger_x = constant_x
	finger_y = constant_y
}

//Location
var p_dir = point_direction(constant_x, constant_y, finger_x, finger_y)
var p_dis = clamp(point_distance(constant_x, constant_y, finger_x, finger_y), 0, sprite_get_width(spr_joystick_bg) / 2)
x = constant_x + lengthdir_x(p_dis, p_dir)
y = constant_y + lengthdir_y(p_dis, p_dir)