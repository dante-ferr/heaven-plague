/// @description Insert description here
// You can write your code in this editor

event_inherited()

state = "stop"
rage = false

start_vel = 2.6
vel = start_vel
ball_vel = 7.5

max_hp = 5000
hp = max_hp

ball_dist = 28
dist_kael = 100
shadow = spr_small_shadow

timer_kick_start_frame = 0
timer_kick_start_max = 18
timer_kick_start = timer_kick_start_max

timer_kick_end_max = 40
timer_kick_end = timer_kick_end_max

pd = 0

collided = false

dash_mode = "take_ball"
kick_mode = "kick"
draw_mk_line = false

kick_times = 0

timer_dash_max = 4
timer_dash = timer_dash_max

mk_impact_spd = .25
mk_impact_frame = 0

start_bo_chance = 7
bo_chance = start_bo_chance

dash_vel = 5

/*
x1 = x
y1 = y
x2 = x + lengthdir_x(vel, pd)
y2 = y + lengthdir_y(vel, pd)