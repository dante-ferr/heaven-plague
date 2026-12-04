/// @description Insert description here
// You can write your code in this editor

event_inherited()

//shadow = spr_medium_shadow

stage = 1

#region Frames duration
//Axe Attack
for (var i = 0; i < 2; i ++)
{
	var add = i * 50
	frame_duration[12 + add] = 50
	frame_duration[13 + add] = 300
	frame_duration[14 + add] = -30
	frame_duration[15 + add] = -10
	frame_duration[16 + add] = 25
	frame_duration[17 + add] = 50
	frame_duration[18 + add] = -30
	frame_duration[19 + add] = -10
	frame_duration[20 + add] = 300
}

//Root Attack
frame_duration[29] = 1800

//Stage 2 Transformation
frame_duration[37] = 600

//Stage 2 Tree Punch
frame_duration[61] = 50
frame_duration[62] = 100
frame_duration[67] = 350

//Stage 2 Hazelnut Attack
frame_duration[82] = -30
frame_duration[83] = -30

//Stage 3 Transformation
frame_duration[91] = 400

#endregion

//Root Attack
save_kael_pos_root = true
root_created = false

kael_pos_root_x = 0
kael_pos_root_y = 0

root_x = 0
root_y = 0

//Hp
max_hp = 5000
hp = max_hp

//Vel
start_vel = 2.2
gb_vel = 3
vel = start_vel
velh = 0
velv = 0

kael_dir = 0
op_kael_dir = 0

//State
state = "stop"

//Distance to Kael
dist_kael = 25

//Dash
dash_vel = 9

timer_dash_max = 11
timer_dash = timer_dash_max

//Dist kael
dist_kael = 60

//Dir
dir = 0