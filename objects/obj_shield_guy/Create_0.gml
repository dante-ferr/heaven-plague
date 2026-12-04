/// @description Insert description here
// You can write your code in this editor

event_inherited()

shadow = spr_medium_shadow

//Vel and positions
start_vel = 2
vel = start_vel
stop = .5

sh_hand_x = 0
sh_hand_y = 0

//Atributes
max_hp = 6000
hp = max_hp

damage = 350

//Shield
shield_is_back = false

//States
state = "stop"

//Timer attack
timer_attack_start_max = 40
timer_attack_start = timer_attack_start_max

timer_attack_end_max = 30
timer_attack_end = timer_attack_end_max

//Timer stunned
timer_stunned_max = 120
timer_stunned = timer_stunned_max

//Timer jump
timer_jump_max = 40
timer_jump = timer_jump_max

//Distances
dist_kael = 45

//Jump
pd_jump = 0

//Rage
rage = false