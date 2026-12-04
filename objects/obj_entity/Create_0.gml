/// @description Insert description here
// You can write your code in this editor

//My surface
//surf = surface_create(sprite_width, sprite_height)

//Animation
for (var i = 0; i < image_number; i ++)
{
	frame_duration[i] = 0
}

//Shadow and distance to ground
shadow = spr_small_shadow
draw_shadow = true

dtg = 0

//Speed and position
velh = 0
velv = 0
vel = 0

my_x = x
my_y = y

//States
jump_state = "up"

//Image
a_start = 0
a_end = 0

image_spd = 1

//Adversary and side
adversary = noone

side = 0
facing_north = false

//Push
push = true

timer_push_max = 5
timer_push = 0

push_dir = 0
push_power = 0

//Dash
timer_dash_start_max = 3
timer_dash_start = timer_dash_start_max
timer_dash_end_max = 12
timer_dash_end = timer_dash_end_max

//Dust
max_timer_create_dust = 15
for (var i = 0; i < 3; i ++)
{
	timer_create_dust[i] = 0
}

timer_stunned = 0

//Defense
defense = false

//Jump
jump = false
jump_strength = 0