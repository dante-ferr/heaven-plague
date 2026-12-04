/// @description Insert description here
// You can write your code in this editor

event_inherited()

global.destroy_clone = false

//Rage
rage = false

//Shadow
shadow = spr_small_shadow

//States
state = "stop"
moving_mode = "approach"

//Attack
ab_mega = false

//Teleport
global.googy_teleport_start_angle = 0

x_teleport = x
y_teleport = y
dist_teleport = 150
teleport_collide = false

tele_circun_spaces = 0
second_check = false
dta_0 = 0

teleport_wall_sep = 40
teleport_mode = "disappearing"

//Clones
clones_number = 3
i_am_clone = false
clones_exists = false
clone_id = 0

dad = 0

//---------Chances
chance_attack_ball_start = 5.2
chance_attack_ball = chance_attack_ball_start

chance_back_off_start = 5.05
chance_back_off = chance_back_off_start

chance_laugh_start = 2.45
chance_laugh = chance_laugh_start

chance_teleport_start = 6.25
chance_teleport = chance_teleport_start

chance_mockery_start = .8
chance_mockery = chance_mockery_start

chance_create_clone_start = 99.3
chance_create_clone = chance_create_clone_start

//Vel and position
pd = 0

start_vel = 2.5
vel = start_vel

velh = 0
velv = 0

//Hp
max_hp = 4500
hp = max_hp

//Dist
dist_kael = 130

//Attack
attack_ball_times = 0
mega_attack_ball_frame = 0

attack_ball_number = 1

//Timer attack laugh
timer_attack_laugh_start_max = 40
timer_attack_laugh_start = timer_attack_laugh_start_max

timer_attack_laugh_end_max = 30
timer_attack_laugh_end = timer_attack_laugh_end_max

//Timer attack ball
timer_attack_ball_start_max_mega = 25
timer_attack_ball_start_max_wclones = 10
timer_attack_ball_start_max_wnclones = 5

timer_attack_ball_start_max = timer_attack_ball_start_max_wnclones
timer_attack_ball_start = timer_attack_ball_start_max

timer_attack_ball_end_max_mega = 40
timer_attack_ball_end_max_wclones = 50
timer_attack_ball_end_max_wnclones = 30

timer_attack_ball_end_max = timer_attack_ball_end_max_wnclones
timer_attack_ball_end = timer_attack_ball_end_max

//Timer mockery
timer_mockery_max = 94
timer_mockery = timer_mockery_max

//Timer conjuring clone
timer_conjuring_clone_max = 40
timer_conjuring_clone = timer_conjuring_clone_max